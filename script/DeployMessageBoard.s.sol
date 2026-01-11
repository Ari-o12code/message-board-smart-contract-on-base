// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script} from "forge-std/Script.sol";
import {MessageBoard} from "../src/MessageBoard.sol";

contract DeployMessageBoard is Script {
    function run() external returns (MessageBoard) {
        vm.startBroadcast();
        MessageBoard messageBoard = new MessageBoard();
        vm.stopBroadcast();
        return messageBoard;
    }
}
