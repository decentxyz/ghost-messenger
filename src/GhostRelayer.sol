// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {IGhostReceiver} from "./interfaces/IGhostReceiver.sol";
import {FeeValidation} from "./utils/FeeValidation.sol";

abstract contract GhostRelayer {
    address internal relayer;
    error InvalidRelayer();

    constructor(address _relayer) {
        relayer = _relayer;
    }

    modifier onlyRelayer() {
      if (msg.sender != relayer) revert InvalidRelayer();
      _;
    }
}