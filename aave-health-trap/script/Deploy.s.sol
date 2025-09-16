// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/AaveHealthFactorTrap.sol";

contract DeployTrap is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        // Deploy trap with threshold=120 and msg.sender as owner
        new AaveHealthFactorTrap(120, msg.sender);

        vm.stopBroadcast();
    }
}
