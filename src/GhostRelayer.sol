// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {IGhostReceiver} from "./interfaces/IGhostReceiver.sol";
import {FeeValidation} from "./utils/FeeValidation.sol";
import {Owned} from "@solmate/auth/Owned.sol";

abstract contract GhostRelayer is Owned {
    mapping(uint256 peerId => address sender) peers;
    address internal relayer;

    error InvalidRelayer();
    error OnlyPeer();
    error NoPeer();

    constructor(address _relayer, address _owner) Owned(_owner) {
        relayer = _relayer;
    }

    modifier onlyRelayer() {
        if (msg.sender != relayer) revert InvalidRelayer();
        _;
    }

    function transferRelayer(address _relayer) public onlyOwner {
        relayer = _relayer;
    }

    function setPeer(uint256 peerId, address _sender) public onlyOwner {
        peers[peerId] = _sender;
    }

    function getPeer(uint256 peerId) public view returns (address) {
        return peers[peerId];
    }
}
