// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {IGhostReceiver} from "./IGhostReceiver.sol";
import {IGhostSender} from "./IGhostSender.sol";

interface IGhostMessenger is IGhostReceiver, IGhostSender {

}