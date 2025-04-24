// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

interface IGhostSender {
  event gmSent(uint256 srcChainId, uint256 dstChainId,address to,bytes message, bytes signature);
  function gmSend(uint256 srcChainId, uint256 dstChainId,address to,bytes calldata message, bytes calldata signature) payable external;
}