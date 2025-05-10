// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract FeeValidation {
    error WrongSig();
    error WrongSigLength();

    string constant BANNER = "\x19Ethereum Signed Message:\n32";
    address signer;

    constructor(address _signer) {
        signer = _signer;
    }

    function verifySignature(bytes memory packedInfo, bytes memory signature) public view {
        bytes32 constructedHash = keccak256(abi.encodePacked(BANNER, keccak256(packedInfo)));
        (bytes32 r, bytes32 s, uint8 v) = _splitSignature(signature);
        address recovered = ecrecover(constructedHash, v, r, s);
        if (recovered != signer) revert WrongSig();
    }

    /**
     * @dev Splits an Ethereum signature into its components (r, s, v).
     * @param signature The Ethereum signature.
     */
    function _splitSignature(bytes memory signature) private pure returns (bytes32 r, bytes32 s, uint8 v) {
        if (signature.length != 65) revert WrongSigLength();

        assembly {
            r := mload(add(signature, 32))
            s := mload(add(signature, 64))
            v := byte(0, mload(add(signature, 96)))
        }
    }
}
