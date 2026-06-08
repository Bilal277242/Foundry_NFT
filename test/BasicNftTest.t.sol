//SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {DeployBasicNft} from "../script/DeployNft.s.sol";
import {BasicNft} from "../src/BasicNft.sol";

contract BasicNftTest is Test {
    DeployBasicNft deployer;
    BasicNft basicNft;
    address user = makeAddr("user");

    string private constant PIA =
        "ipfs://QmQsUrUs5nuzL2pANKiuYP7qgpPSvHWZeM3Lz7K9xJdEob";

    function setUp() public {
        deployer = new DeployBasicNft();
        basicNft = deployer.run();
    }

    function testNameIsCorrect() public view {
        string memory expectedName = "Aircrafts";
        string memory actualName = basicNft.name();
        assert(
            keccak256(abi.encodePacked(expectedName)) ==
                keccak256(abi.encodePacked(actualName))
        );
    }

    function testCanMintAndHasABalance() public {
        vm.prank(user);
        basicNft.mintNft(PIA);

        assert(basicNft.balanceOf(user) == 1);
        assert(
            keccak256(abi.encodePacked(PIA)) ==
                keccak256(abi.encodePacked(basicNft.tokenURI(0)))
        );
    }
}
