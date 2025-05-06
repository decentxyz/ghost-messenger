// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {IGhostReceiver} from "./interfaces/IGhostReceiver.sol";
import {FeeValidation} from "./utils/FeeValidation.sol";
import {Owned} from "@solmate/auth/Owned.sol";

abstract contract GhostReceiver is Owned, IGhostReceiver {
    address relayer;
    error InvalidRelayer();

    constructor(address _relayer, address _owner) Owned(_owner){
        relayer = _relayer;
    }

    modifier onlyRelayer() {
      if (msg.sender != relayer) revert InvalidRelayer();
      _;
    }

    function gmReceive(uint256 srcChainId, uint256 dstChainId, bytes calldata message) payable external onlyRelayer {
      _gmReceive(srcChainId, dstChainId, message);
      emit gmReceived(srcChainId, dstChainId, address(this), message);
    }

    function _gmReceive(uint256 srcChainId, uint256 dstChainId, bytes calldata message) internal virtual;

}