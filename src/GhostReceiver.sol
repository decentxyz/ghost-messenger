// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {GhostRelayer} from "./GhostRelayer.sol";
import {IGhostReceiver} from "./interfaces/IGhostReceiver.sol";
import {FeeValidation} from "./utils/FeeValidation.sol";

abstract contract GhostReceiver is IGhostReceiver, GhostRelayer {
  
    function gmReceive(uint256 srcChainId, uint256 dstChainId, bytes calldata message) payable external onlyRelayer {
      _gmReceive(srcChainId, dstChainId, message);
      emit gmReceived(srcChainId, dstChainId, address(this), message);
    }

    function _gmReceive(uint256 srcChainId, uint256 dstChainId, bytes calldata message) internal virtual;

}