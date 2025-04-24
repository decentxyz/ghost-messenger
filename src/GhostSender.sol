// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {IGhostSender} from "./interfaces/IGhostSender.sol";

contract GhostSender is IGhostSender {
  address relayer;
  address owner;
  constructor(address _relayer, address _owner) {
    relayer = _relayer;
    owner = _owner;
  }

  function gmSend(uint256 dstChainId,address to,bytes calldata message, bytes calldata signature) payable external {
    emit gmSent(block.chainid, dstChainId, to, message, signature);
  }

  function setRelayer(address _newRelayer) public {
    if (msg.sender != owner) revert();
    relayer = _newRelayer;
  }

}