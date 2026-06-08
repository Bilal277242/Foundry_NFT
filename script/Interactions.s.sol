//SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {DevOpsTools} from "../lib/foundry-devops/src/DevOpsTools.sol";
import {BasicNft} from "../src/BasicNft.sol";

contract MintBasicNft is Script {
    string private constant PIA =
        "ipfs://QmQsUrUs5nuzL2pANKiuYP7qgpPSvHWZeM3Lz7K9xJdEob";

    function run() external {
        address mostRecentDeployment = DevOpsTools.get_most_recent_deployment(
            "BasicNft",
            block.chainid
        );

        mintNftOnContract(mostRecentDeployment);
    }

    function mintNftOnContract(address contractName) public {
        vm.startBroadcast();
        BasicNft(contractName).mintNft(PIA);
        vm.stopBroadcast();
    }
}
