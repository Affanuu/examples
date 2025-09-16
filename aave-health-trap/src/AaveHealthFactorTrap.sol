// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

/// @title Aave Health Factor Trap
/// @notice Monitors user health factor on Aave and signals if it drops below a threshold
contract AaveHealthFactorTrap is Ownable {
    // Minimum safe health factor
    uint256 public threshold;

    // Track incidents
    event IncidentDetected(address indexed user, uint256 healthFactor);

    constructor(uint256 _threshold, address _owner) Ownable(_owner) {
        threshold = _threshold;
    }

    /// @notice Update the threshold for triggering incidents
    function setThreshold(uint256 _new) external onlyOwner {
        threshold = _new;
    }

    /// @notice Core trap logic
    /// @param healthFactors Array of user health factor values over blocks
    /// @return incident True if an incident should trigger
    function shouldRespond(uint256[] memory healthFactors) public returns (bool incident) {
        if (healthFactors.length == 0) return false;

        uint256 latest = healthFactors[healthFactors.length - 1];
        if (latest < threshold) {
            emit IncidentDetected(msg.sender, latest);
            return true;
        }

        return false;
    }
}

