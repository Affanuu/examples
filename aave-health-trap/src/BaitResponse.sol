// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Bait Response
/// @notice A simple response contract triggered when a trap detects an incident
contract BaitResponse {
    event Responded(address indexed caller, string message);

    function respond() external {
        emit Responded(msg.sender, "Incident detected: Health factor too low!");
    }
}
