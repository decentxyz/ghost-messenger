// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

interface IGhostReceiver {
  event gmReceived(uint256 srcChainId, uint256 dstChainId, bytes data);
  function gmReceive(uint256 srcChainId, bytes calldata data) payable external;
}