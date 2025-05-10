// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

interface IGhostSender {
    event gmSent(uint256 srcChainId, uint256 dstChainId, address to, bytes message, bytes signature, uint256 nonce);

    function gmSend(
        uint256 dstChainId,
        address to,
        bytes calldata message,
        uint256 deadline,
        uint256 fee,
        bytes calldata signature
    ) external payable;
}
