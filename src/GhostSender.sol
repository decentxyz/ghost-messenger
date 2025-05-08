// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {IGhostSender} from "./interfaces/IGhostSender.sol";
import {FeeValidation} from "./utils/FeeValidation.sol";
import {GhostRelayer} from "./GhostRelayer.sol";

abstract contract GhostSender is FeeValidation, GhostRelayer, IGhostSender {
    error CallFailed();
    uint256 private nonce = 1;

    function gmSend(
        uint256 dstChainId,
        address to,
        bytes calldata message,
        bytes calldata signature,
        uint256 timestamp
    ) public payable {
        verifySignature(abi.encode(dstChainId, to, message, timestamp), signature);
        (bool success,) = relayer.call{value: msg.value}("");
        if (!success) revert CallFailed();
        emit gmSent(block.chainid, dstChainId, to, message, signature, nonce);
        nonce +=1;
    }
}
