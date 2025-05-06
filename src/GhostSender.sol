// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {IGhostSender} from "./interfaces/IGhostSender.sol";
import {FeeValidation} from "./utils/FeeValidation.sol";
import {Owned} from "@solmate/auth/Owned.sol";

contract GhostSender is FeeValidation, Owned, IGhostSender {
    address relayer;
    error CallFailed();

    constructor(address _relayer, address _owner, address _feeValidator) FeeValidation(_feeValidator) Owned(_owner){
        relayer = _relayer;
    }

    function gmSend(
        uint256 dstChainId,
        address to,
        bytes calldata message,
        bytes calldata signature,
        uint256 timestamp
    ) external payable override {
        verifySignature(abi.encode(dstChainId, to, message, timestamp), signature);
        (bool success,) = relayer.call{value: msg.value}("");
        if (!success) revert CallFailed();
        emit gmSent(block.chainid, dstChainId, to, message, signature);
    }

    function setRelayer(address _newRelayer) public onlyOwner {
        if (msg.sender != owner) revert();
        relayer = _newRelayer;
    }
}
