// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title MessageBoard
 * @notice A simple, gas-efficient message board contract
 * @dev Users can post messages and view the latest messages
 */
contract MessageBoard {
    struct Message {
        address author;
        string content;
        uint256 timestamp;
    }

    Message[] private messages;

    uint256 public constant MAX_MESSAGE_LENGTH = 280; // Like Twitter!

    event MessagePosted(
        address indexed author,
        string content,
        uint256 timestamp
    );

    error MessageTooLong();
    error EmptyMessage();

    /**
     * @notice Post a new message to the board
     * @param _content The message content
     */
    function postMessage(string calldata _content) external {
        if (bytes(_content).length == 0) revert EmptyMessage();
        if (bytes(_content).length > MAX_MESSAGE_LENGTH)
            revert MessageTooLong();

        messages.push(
            Message({
                author: msg.sender,
                content: _content,
                timestamp: block.timestamp
            })
        );

        emit MessagePosted(msg.sender, _content, block.timestamp);
    }

    /**
     * @notice Get the total number of messages
     * @return The total message count
     */
    function getMessageCount() external view returns (uint256) {
        return messages.length;
    }

    /**
     * @notice Get a specific message by index
     * @param _index The message index
     * @return author The message author
     * @return content The message content
     * @return timestamp The message timestamp
     */
    function getMessage(
        uint256 _index
    )
        external
        view
        returns (address author, string memory content, uint256 timestamp)
    {
        require(_index < messages.length, "Message does not exist");
        Message memory message = messages[_index];
        return (message.author, message.content, message.timestamp);
    }

    /**
     * @notice Get the latest N messages
     * @param _count Number of messages to retrieve
     * @return An array of the latest messages
     */
    function getLatestMessages(
        uint256 _count
    ) external view returns (Message[] memory) {
        uint256 totalMessages = messages.length;
        if (totalMessages == 0) {
            return new Message[](0);
        }

        uint256 count = _count > totalMessages ? totalMessages : _count;
        Message[] memory latestMessages = new Message[](count);

        for (uint256 i = 0; i < count; i++) {
            latestMessages[i] = messages[totalMessages - count + i];
        }

        return latestMessages;
    }
}
