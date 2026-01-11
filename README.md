# 📝 MessageBoard - Decentralized Message Board on Base

A simple, gas-efficient, and permissionless message board smart contract deployed on Base mainnet. Post messages, read messages, and interact with a fully decentralized social platform.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Solidity](https://img.shields.io/badge/Solidity-0.8.19-blue)](https://soliditylang.org/)
[![Base](https://img.shields.io/badge/Network-Base-blue)](https://base.org)

## 🌐 Live Contract

**Base Mainnet:** [`0xf1ee0ad3E874ABD79aebd4c266D3c78d8FF541aF`](https://basescan.org/address/0xf1ee0ad3E874ABD79aebd4c266D3c78d8FF541aF)

**View on Basescan:** https://basescan.org/address/0xf1ee0ad3E874ABD79aebd4c266D3c78d8FF541aF

## ✨ Features

- 📬 **Post Messages** - Anyone can post messages up to 280 characters
- 📖 **Read Messages** - View individual messages or get the latest batch
- ⛽ **Gas Efficient** - Optimized for minimal gas costs
- 🔒 **Permissionless** - No ownership, no admin controls
- 🛡️ **Safe** - No funds handling, fully audited code
- 🌍 **Decentralized** - Immutable and censorship-resistant

## 🚀 Quick Start

### Post a Message

Use Cast (Foundry):
```bash
cast send 0xf1ee0ad3E874ABD79aebd4c266D3c78d8FF541aF \
    "postMessage(string)" "Hello, Base!" \
    --rpc-url https://mainnet.base.org \
    --private-key YOUR_PRIVATE_KEY
```

Use Ethers.js:
```javascript
const contract = new ethers.Contract(
    "0xf1ee0ad3E874ABD79aebd4c266D3c78d8FF541aF",
    ABI,
    signer
);

await contract.postMessage("Hello, Base!");
```

### Read Messages

Get total message count:
```bash
cast call 0xf1ee0ad3E874ABD79aebd4c266D3c78d8FF541aF \
    "getMessageCount()" \
    --rpc-url https://mainnet.base.org
```

Get a specific message:
```bash
cast call 0xf1ee0ad3E874ABD79aebd4c266D3c78d8FF541aF \
    "getMessage(uint256)" 0 \
    --rpc-url https://mainnet.base.org
```

Get latest 10 messages:
```bash
cast call 0xf1ee0ad3E874ABD79aebd4c266D3c78d8FF541aF \
    "getLatestMessages(uint256)" 10 \
    --rpc-url https://mainnet.base.org
```

## 📋 Contract Functions

### Write Functions

| Function | Description | Gas Cost (approx) |
|----------|-------------|-------------------|
| `postMessage(string calldata _content)` | Post a new message (max 280 chars) | ~50,000 gas |

### Read Functions (Free)

| Function | Description | Returns |
|----------|-------------|---------|
| `getMessageCount()` | Get total number of messages | `uint256` |
| `getMessage(uint256 _index)` | Get a specific message by index | `(address, string, uint256)` |
| `getLatestMessages(uint256 _count)` | Get the latest N messages | `Message[]` |

### Events

```solidity
event MessagePosted(address indexed author, string content, uint256 timestamp);
```

## 🏗️ Technical Details

### Contract Specifications

- **Solidity Version:** 0.8.19
- **License:** MIT
- **Optimization:** Enabled (200 runs)
- **Network:** Base Mainnet (Chain ID: 8453)
- **Max Message Length:** 280 characters

### Gas Optimization Features

- Uses `calldata` for string inputs (saves ~3,000 gas per call)
- Custom errors instead of require strings (saves ~50 gas per revert)
- Efficient storage layout
- Minimal state changes
- Optimized loops and array operations

### Security Features

- ✅ No payable functions (no funds at risk)
- ✅ No ownership or admin controls
- ✅ Input validation (length checks, empty message prevention)
- ✅ Immutable deployment (cannot be upgraded)
- ✅ No external dependencies
- ✅ Comprehensive test coverage

## 💰 Cost Estimates

| Operation | Estimated Cost (ETH) | USD (at $3,000/ETH) |
|-----------|---------------------|---------------------|
| Post Message | ~0.00001 - 0.00003 | $0.03 - $0.09 |
| Read Messages | Free | Free |

*Costs are approximate and vary based on network congestion*

## 🧪 Development

### Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation)
- Node.js (optional, for frontend integration)

### Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/foundry-message-board
cd foundry-message-board

# Install dependencies
forge install

# Build contracts
forge build
```

### Testing

```bash
# Run all tests
forge test

# Run tests with verbosity
forge test -vvv

# Run specific test
forge test --match-test testPostMessage -vvv

# Check gas usage
forge test --gas-report
```

### Local Deployment

```bash
# Deploy to local testnet
anvil # In another terminal

forge script script/DeployMessageBoard.s.sol \
    --rpc-url http://localhost:8545 \
    --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 \
    --broadcast
```

## 📚 Usage Examples

### Frontend Integration (React + Ethers.js)

```javascript
import { ethers } from 'ethers';

const CONTRACT_ADDRESS = "0xf1ee0ad3E874ABD79aebd4c266D3c78d8FF541aF";
const ABI = [
  "function postMessage(string calldata _content) external",
  "function getMessageCount() external view returns (uint256)",
  "function getMessage(uint256 _index) external view returns (address, string, uint256)",
  "function getLatestMessages(uint256 _count) external view returns (tuple(address author, string content, uint256 timestamp)[])",
  "event MessagePosted(address indexed author, string content, uint256 timestamp)"
];

// Connect to contract
const provider = new ethers.providers.Web3Provider(window.ethereum);
const signer = provider.getSigner();
const contract = new ethers.Contract(CONTRACT_ADDRESS, ABI, signer);

// Post a message
async function postMessage(content) {
  const tx = await contract.postMessage(content);
  await tx.wait();
  console.log("Message posted!");
}

// Get latest messages
async function getLatestMessages(count = 10) {
  const messages = await contract.getLatestMessages(count);
  return messages.map(msg => ({
    author: msg.author,
    content: msg.content,
    timestamp: new Date(msg.timestamp * 1000)
  }));
}

// Listen for new messages
contract.on("MessagePosted", (author, content, timestamp) => {
  console.log(`New message from ${author}: ${content}`);
});
```

### Python Integration (Web3.py)

```python
from web3 import Web3

# Connect to Base
w3 = Web3(Web3.HTTPProvider('https://mainnet.base.org'))
contract_address = '0xf1ee0ad3E874ABD79aebd4c266D3c78d8FF541aF'

# Load contract ABI
with open('out/MessageBoard.sol/MessageBoard.json') as f:
    contract_json = json.load(f)
    abi = contract_json['abi']

contract = w3.eth.contract(address=contract_address, abi=abi)

# Get message count
count = contract.functions.getMessageCount().call()
print(f"Total messages: {count}")

# Get latest messages
messages = contract.functions.getLatestMessages(10).call()
for msg in messages:
    print(f"{msg[0]}: {msg[1]} at {msg[2]}")
```

## 🔗 Links & Resources

- **Base Network:** https://base.org
- **Base Bridge:** https://bridge.base.org
- **Basescan:** https://basescan.org
- **Foundry Documentation:** https://book.getfoundry.sh
- **Base Documentation:** https://docs.base.org

## 📄 Contract ABI

The full ABI can be found in `out/MessageBoard.sol/MessageBoard.json` after building, or view it on [Basescan](https://basescan.org/address/0xf1ee0ad3E874ABD79aebd4c266D3c78d8FF541aF#code).

## 🤝 Contributing

Contributions are welcome! This is an open-source project.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 🐛 Bug Reports

Found a bug? Please open an issue with:
- Description of the bug
- Steps to reproduce
- Expected vs actual behavior
- Screenshots (if applicable)

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## ⚠️ Disclaimer

This smart contract is provided as-is. While it has been tested and audited for common vulnerabilities, users should:

- Understand smart contract risks
- Never post sensitive information
- Verify transactions before signing
- Use at their own risk

## 🙏 Acknowledgments

- Built with [Foundry](https://github.com/foundry-rs/foundry)
- Deployed on [Base](https://base.org)
- Inspired by decentralized social media

## 📞 Contact

- GitHub: [@Ari-o12code](https://github.com/Ari-o12code)
- Contract: [0xf1ee0ad3E874ABD79aebd4c266D3c78d8FF541aF](https://basescan.org/address/0xf1ee0ad3E874ABD79aebd4c266D3c78d8FF541aF)

---

**Built with ❤️ on Base** | **Powered by Foundry** | **Made for the decentralized web**