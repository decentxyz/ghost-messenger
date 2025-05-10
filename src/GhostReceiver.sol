// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {GhostRelayer} from "./GhostRelayer.sol";
import {IGhostReceiver} from "./interfaces/IGhostReceiver.sol";
import {FeeValidation} from "./utils/FeeValidation.sol";

abstract contract GhostReceiver is IGhostReceiver, GhostRelayer {
    function gmReceive(uint256 srcChainId, address from, bytes calldata message) public payable onlyRelayer {
        if (from != peers[srcChainId]) revert OnlyPeer();
        _gmReceive(srcChainId, message);
        emit gmReceived(srcChainId, block.chainid, address(this), message);
    }

    function _gmReceive(uint256 srcChainId, bytes calldata message) internal virtual;
}
