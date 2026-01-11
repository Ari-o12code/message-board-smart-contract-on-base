// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Test, console} from "forge-std/Test.sol";
import {MessageBoard} from "../src/MessageBoard.sol";
import {DeployMessageBoard} from "../script/DeployMessageBoard.s.sol";

contract MessageBoardTest is Test {
    MessageBoard public messageBoard;
    address public user1 = makeAddr("user1");
    address public user2 = makeAddr("user2");

    // Declare the event for testing
    event MessagePosted(
        address indexed author,
        string content,
        uint256 timestamp
    );

    function setUp() public {
        DeployMessageBoard deployer = new DeployMessageBoard();
        messageBoard = deployer.run();
    }

    function testPostMessage() public {
        vm.prank(user1);
        messageBoard.postMessage("Hello, Base!");

        assertEq(messageBoard.getMessageCount(), 1);
    }

    function testPostMessageEmitsEvent() public {
        vm.expectEmit(true, false, false, true);
        emit MessagePosted(user1, "Test message", block.timestamp);

        vm.prank(user1);
        messageBoard.postMessage("Test message");
    }

    function testGetMessage() public {
        vm.prank(user1);
        messageBoard.postMessage("First message");

        (
            address author,
            string memory content,
            uint256 timestamp
        ) = messageBoard.getMessage(0);

        assertEq(author, user1);
        assertEq(content, "First message");
        assertEq(timestamp, block.timestamp);
    }

    function testGetLatestMessages() public {
        vm.prank(user1);
        messageBoard.postMessage("Message 1");

        vm.prank(user2);
        messageBoard.postMessage("Message 2");

        vm.prank(user1);
        messageBoard.postMessage("Message 3");

        MessageBoard.Message[] memory latest = messageBoard.getLatestMessages(
            2
        );

        assertEq(latest.length, 2);
        assertEq(latest[0].content, "Message 2");
        assertEq(latest[1].content, "Message 3");
    }

    function testRevertWhenMessageTooLong() public {
        string memory longMessage = new string(281);

        vm.expectRevert(MessageBoard.MessageTooLong.selector);
        messageBoard.postMessage(longMessage);
    }

    function testRevertWhenEmptyMessage() public {
        vm.expectRevert(MessageBoard.EmptyMessage.selector);
        messageBoard.postMessage("");
    }

    function testRevertWhenGettingNonexistentMessage() public {
        vm.expectRevert("Message does not exist");
        messageBoard.getMessage(0);
    }

    function testMultipleUsers() public {
        vm.prank(user1);
        messageBoard.postMessage("User 1 message");

        vm.prank(user2);
        messageBoard.postMessage("User 2 message");

        assertEq(messageBoard.getMessageCount(), 2);

        (address author1, , ) = messageBoard.getMessage(0);
        (address author2, , ) = messageBoard.getMessage(1);

        assertEq(author1, user1);
        assertEq(author2, user2);
    }
}
