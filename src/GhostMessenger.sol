// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {GhostRelayer} from "./GhostRelayer.sol";
import {GhostReceiver} from "./GhostReceiver.sol";
import {GhostSender} from "./GhostSender.sol";
import {FeeValidation} from "./utils/FeeValidation.sol";

abstract contract GhostMessenger is GhostSender, GhostReceiver {
    constructor(
        address _relayer,
        address _owner,
        address _feeValidator
    ) GhostRelayer(_relayer, _owner) FeeValidation(_feeValidator) {}
}
