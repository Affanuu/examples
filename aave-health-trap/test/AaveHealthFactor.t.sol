// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/AaveHealthFactorTrap.sol";

contract AaveHealthFactorTrapTest is Test {
    AaveHealthFactorTrap trap;

    function setUp() public {
        // threshold = 120, owner = address(this)
        trap = new AaveHealthFactorTrap(120, address(this));
    }

    function test_NoIncidentWhenAboveThreshold() public {
        // Create an array with 2 health factor values
        uint256[] memory healthFactors = new uint256[](2);
        healthFactors[0] = 150;
        healthFactors[1] = 140; // still above 120

        bool incident = trap.shouldRespond(healthFactors);
        assertFalse(incident, "No incident expected");
    }

    function test_IncidentWhenBelowThreshold() public {
        // Create an array with 2 health factor values
        uint256[] memory healthFactors = new uint256[](2);
        healthFactors[0] = 150;
        healthFactors[1] = 100; // below 120

        bool incident = trap.shouldRespond(healthFactors);
        assertTrue(incident, "Incident should be triggered");
    }
}
