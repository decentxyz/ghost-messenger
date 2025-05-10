// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {IGhostSender} from "./interfaces/IGhostSender.sol";
import {FeeValidation} from "./utils/FeeValidation.sol";
import {GhostRelayer} from "./GhostRelayer.sol";

abstract contract GhostSender is FeeValidation, GhostRelayer, IGhostSender {
    error CallFailed();
    error InsufficientFee();

    uint256 private nonce = 1;

    function gmSend(
        uint256 dstChainId, // dst chain for message to go to
        address to, // dst contract for message to be called
        bytes calldata message, // any additional data to be passed
        uint256 deadline, // deadline for function call
        uint256 fee, // value of call
        bytes calldata signature
    ) public payable {
        if (to != peers[dstChainId]) revert OnlyPeer();
        if (msg.value < fee) revert InsufficientFee();
        verifySignature(abi.encode(dstChainId, to, message, deadline, fee), signature);
        (bool success,) = relayer.call{value: fee}("");
        if (!success) revert CallFailed();
        emit gmSent(block.chainid, dstChainId, to, message, signature, nonce);
        nonce += 1;
    }
}
