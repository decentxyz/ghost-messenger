// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

interface IGhostReceiver {
    event gmReceived(uint256 srcChainId, uint256 dstChainId, address to, bytes message);

    function gmReceive(uint256 srcChainId, address from, bytes calldata message) external payable;
}
