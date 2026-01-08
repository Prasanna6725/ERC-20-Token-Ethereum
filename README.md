# MyToken (MTK) - ERC-20 Token Smart Contract

A beginner-friendly ERC-20 token smart contract built on Ethereum using Solidity 0.8.x. This project demonstrates the fundamentals of cryptocurrency tokens and the ERC-20 standard that powers thousands of tokens in the Ethereum ecosystem.

## 📋 Table of Contents

- [Overview](#overview)
- [Token Details](#token-details)
- [Features](#features)
- [What is ERC-20?](#what-is-erc-20)
- [Getting Started](#getting-started)
- [How to Deploy](#how-to-deploy)
- [How to Use](#how-to-use)
- [Testing](#testing)
- [Understanding the Code](#understanding-the-code)
- [Learning Outcomes](#learning-outcomes)
- [Common Mistakes to Avoid](#common-mistakes-to-avoid)
- [Security Considerations](#security-considerations)

## 🎯 Overview

MyToken is a fully functional ERC-20 compliant cryptocurrency token smart contract. It represents a digital asset that can be transferred between addresses, approved for spending, and tracked with precise balances. While simplified for educational purposes, this contract implements the same core principles used by major tokens like USDT, LINK, and DAI.

This project is perfect for anyone wanting to:
- Learn how cryptocurrency tokens work
- Understand smart contract development
- Get hands-on experience with the Ethereum ecosystem
- Build their first blockchain portfolio project

## 💰 Token Details

| Property | Value |
|----------|-------|
| **Name** | MyToken |
| **Symbol** | MTK |
| **Decimals** | 18 |
| **Total Supply** | 1,000,000 MTK (configurable) |
| **Standard** | ERC-20 |
| **Blockchain** | Ethereum |
| **Language** | Solidity 0.8.x+ |

### Understanding Decimals

Decimals represent the number of decimal places for token amounts. With 18 decimals (the Ethereum standard):
- 1 MTK = 1,000,000,000,000,000,000 (10^18) smallest units
- Displayed amounts are the value divided by 10^18

This is why when deploying with 1 million tokens and 18 decimals, you pass: `1000000000000000000000000`

## ✨ Features

- ✅ **Token Metadata**: Name, symbol, decimals, and total supply
- ✅ **Balance Tracking**: Maintains accurate balances for all addresses
- ✅ **Standard Transfers**: Send tokens to other addresses using `transfer()`
- ✅ **Approve/TransferFrom Pattern**: Allow third parties to spend tokens on your behalf
- ✅ **Event Emission**: Transparent logging of all token movements and approvals
- ✅ **Input Validation**: Protection against common mistakes (zero address, insufficient balance)
- ✅ **ERC-20 Compatible**: Works with wallets, exchanges, and DeFi protocols
- ✅ **Well-Documented Code**: Clear comments explaining every function

## 🤔 What is ERC-20?

**ERC-20** stands for "Ethereum Request for Comment 20" and is a standardized interface for fungible tokens on Ethereum.

### Why Standards Matter

Just like HTTP is a standard for web protocols and JSON is a standard for data format, ERC-20 is a standard for how tokens behave. This standardization enables:

1. **Wallet Compatibility**: Any wallet that supports ERC-20 can handle your token
2. **Exchange Listing**: Exchanges can list your token because it follows the standard interface
3. **DeFi Integration**: Smart contracts can automatically work with ERC-20 tokens
4. **User Familiarity**: Users understand how to interact with your token

### ERC-20 Core Functions

| Function | Purpose | Returns |
|----------|---------|---------|
| `transfer(to, amount)` | Send your tokens to someone | bool (success) |
| `transferFrom(from, to, amount)` | Send someone else's tokens (with permission) | bool (success) |
| `approve(spender, amount)` | Grant permission for someone to spend tokens | bool (success) |
| `balanceOf(address)` | Check token balance of an address | uint256 (balance) |
| `allowance(owner, spender)` | Check how much you can spend on behalf of owner | uint256 (amount) |

### ERC-20 Events

Events provide transparency by logging all token movements:

- **Transfer(from, to, value)**: Logged whenever tokens move
- **Approval(owner, spender, value)**: Logged when approvals are set

## 🚀 Getting Started

### Prerequisites

- A web browser (no installation required!)
- Basic understanding of programming concepts
- Curiosity about blockchain technology

### What You'll Learn

1. **Smart Contract Basics**: Writing and deploying code to the blockchain
2. **Token Economics**: How token supply, transfers, and balances work
3. **State Management**: Using mappings to track balances and allowances
4. **Event Logging**: Using events for transparency and auditability
5. **Input Validation**: Protecting contracts from invalid operations
6. **The Approve/TransferFrom Pattern**: Essential pattern for delegated transfers

## 📝 How to Deploy

### Step 1: Access RemixIDE

1. Open your browser and navigate to [https://remix.ethereum.org/](https://remix.ethereum.org/)
2. Remix IDE is a browser-based development environment with no installation needed
3. Wait for the interface to load

### Step 2: Create New File

1. Click on the **File Explorer** tab (folder icon)
2. Look for the "contracts" folder (or create one by clicking the + icon next to "File Explorer")
3. Right-click and select "New File"
4. Name it **MyToken.sol**

### Step 3: Paste Contract Code

1. Copy the entire content from `contracts/MyToken.sol`
2. Paste it into the newly created `MyToken.sol` file in Remix
3. The file should now show the complete ERC-20 implementation

### Step 4: Configure Compiler

1. Click the **Solidity Compiler** tab (the icon that looks like ":;" or a gauge)
2. In the "Compiler" dropdown, select version **0.8.0** or any 0.8.x version
3. Ensure "Optimization" is **OFF** (unchecked) for clearer learning
4. Click **"Compile MyToken.sol"** button

### Step 5: Verify Compilation

- ✅ **Success**: Green checkmark next to "Solidity Compiler" tab, no error messages
- ❌ **Error**: Red X or error messages - check your code matches the provided contract

### Step 6: Deploy Contract

1. Click the **Deploy & Run Transactions** tab (the icon that looks like a rocket or play button)
2. In the "Environment" dropdown, select **"JavaScript VM"**
   - This creates a local test blockchain in your browser (perfect for learning)
   - No real ETH needed, no real blockchain costs
3. Leave "Account" as the default (first account)
4. In the "Deploy" section, select **"MyToken"** from the dropdown
5. In the "Constructor Parameters" field, enter the total supply:
   ```
   1000000000000000000000000
   ```
   - This creates 1,000,000 tokens with 18 decimals
   - (1 million × 10^18)

6. Click **"Deploy"** button
7. Wait a moment for the transaction to process

### Step 7: Verify Deployment

1. Look for **"Deployed Contracts"** section at the bottom
2. You should see "MyToken" with a blue arrow/expansion symbol
3. Click to expand and see the available functions
4. Your token is now live and ready to use!

## 💻 How to Use

Once deployed, you can interact with your token using the functions displayed in the "Deployed Contracts" section.

### Check Your Balance

```
Function: balanceOf
Input: Your address (click the copy icon next to your account in the Account dropdown)
Output: Shows your token balance (should be 1000000000000000000000000)
```

1. Expand the MyToken contract in "Deployed Contracts"
2. Find and click the **"balanceOf"** function
3. Copy your address from the "Account" dropdown
4. Paste it into the address field
5. Click the blue **"balanceOf"** button
6. View the result (your full supply in smallest units)

### Check Token Information

```
Function: getTokenInfo
Output: Returns (name, symbol, decimals, totalSupply)
```

1. Click **"getTokenInfo"** button
2. You'll see all four values returned:
   - Name: "MyToken"
   - Symbol: "MTK"
   - Decimals: 18
   - Total Supply: 1000000000000000000000000

### Transfer Tokens

```
Function: transfer(address to, uint256 value)
```

**Example Transfer:**

1. Copy a **different account address** from the Account dropdown (not your current one)
2. In the MyToken contract, find the **"transfer"** function
3. Enter the parameters:
   - `to`: The copied address
   - `value`: Amount to send in smallest units
     - For 100 tokens: `100000000000000000000` (100 × 10^18)
     - For 1 token: `1000000000000000000` (1 × 10^18)
4. Click the red/orange **"transfer"** button (it's red because it changes state)
5. The transaction will execute
6. Check the transaction logs to see the Transfer event

**Verify the Transfer:**
1. Check your balance again: `balanceOf(yourAddress)` - should be reduced
2. Check recipient balance: `balanceOf(recipientAddress)` - should show the transferred amount

### Approve Someone to Spend Your Tokens

```
Function: approve(address spender, uint256 amount)
```

This is like writing a check and giving someone permission to cash it. They cannot spend more than you approved.

1. Copy a **different account address**
2. In the MyToken contract, find **"approve"**
3. Enter:
   - `spender`: The address you're approving
   - `value`: Maximum amount they can spend
     - For 50 tokens: `50000000000000000000` (50 × 10^18)
4. Click **"approve"** button
5. You'll see an Approval event in the transaction logs

### Transfer on Behalf of Someone (TransferFrom)

```
Function: transferFrom(address from, address to, uint256 value)
```

This function lets an approved spender move tokens on behalf of the owner.

**Prerequisites:**
- Address A must have approved address B to spend tokens (using approve)
- You must be address B (the spender)

**Steps:**
1. Switch to the **Account** that was approved as a spender
2. In the MyToken contract, find **"transferFrom"**
3. Enter:
   - `from`: The address that approved you (the owner)
   - `to`: Where the tokens should go
   - `value`: Amount to transfer
4. Click **"transferFrom"** button
5. Check that:
   - Owner's balance decreased
   - Recipient's balance increased
   - The spender's allowance decreased

### Check Allowance

```
Function: allowance(address owner, address spender)
```

This shows how much a spender is allowed to transfer from an owner.

1. In the MyToken contract, find **"allowance"**
2. Enter:
   - `owner`: The address that approved
   - `spender`: The approved spender
3. Click **"allowance"** button
4. See the remaining amount the spender can transfer

## 🧪 Testing

### Test Scenario 1: Basic Transfer
**Objective**: Verify that tokens can be transferred between accounts

1. Deploy the contract with 1,000,000 tokens
2. Check your initial balance: `balanceOf(yourAddress)` → Should show full supply
3. Copy a different account address
4. Transfer 100 tokens to that address
5. Check your new balance → Should decrease by 100 tokens (with 18 decimals: 100000000000000000000)
6. Check recipient balance → Should increase by 100 tokens
7. Look at transaction logs for Transfer event
8. ✅ **Result**: Transfer successful if balances changed correctly and event was emitted

### Test Scenario 2: Approve and TransferFrom
**Objective**: Test the approve/transferFrom delegation pattern

1. You are Account A with 1,000,000 tokens
2. Approve Account B to spend 500 tokens: `approve(B_address, 500000000000000000000)`
3. Check allowance: `allowance(A_address, B_address)` → Should show 500 tokens
4. Switch to Account B
5. Have Account B transfer 200 tokens from A to C: `transferFrom(A_address, C_address, 200000000000000000000)`
6. Check allowances again: `allowance(A_address, B_address)` → Should now show 300 tokens remaining
7. Check A's balance → Decreased by 200
8. Check C's balance → Increased by 200
9. ✅ **Result**: delegated transfer works if allowance decremented and balances updated correctly

### Test Scenario 3: Zero Address Protection
**Objective**: Verify that tokens cannot be transferred to address(0) (prevented burning)

1. Try to transfer to address: `0x0000000000000000000000000000000000000000`
2. The transaction should fail with error: "Cannot transfer to zero address"
3. ✅ **Result**: Error message confirms zero address validation works

### Test Scenario 4: Insufficient Balance
**Objective**: Verify that you cannot transfer more than you own

1. Account A has 1,000,000 tokens
2. Try to transfer 2,000,000 tokens
3. The transaction should fail with error: "Insufficient balance"
4. ✅ **Result**: Balance validation prevents over-transfers

### Test Scenario 5: Insufficient Allowance
**Objective**: Verify that transferFrom respects allowance limits

1. Account A has 1,000,000 tokens
2. Account A approves Account B for only 500 tokens
3. Account B tries transferFrom with 1,000 tokens
4. The transaction should fail with error: "Insufficient allowance"
5. ✅ **Result**: Allowance validation prevents unauthorized transfers

### Test Scenario 6: Multiple Transfers
**Objective**: Verify that multiple sequential transfers work correctly

1. Perform 5 transfers to different accounts
2. Check that each account received the correct amount
3. Check that your balance decreased by the sum of all transfers
4. Check that total of all balances equals totalSupply
5. ✅ **Result**: Balances remain consistent across multiple operations

## 📚 Understanding the Code

### Key Concepts

#### State Variables
```solidity
mapping(address => uint256) public balanceOf;
```
This is like a phonebook: given an address, it tells you the balance. Maps store key-value pairs.

#### Events
```solidity
event Transfer(address indexed from, address indexed to, uint256 value);
```
Events log important actions. The `indexed` keyword allows filtering (like a searchable log). Events are essential for:
- Transparency (users can see all transactions)
- Off-chain monitoring (web apps tracking token movements)
- Standards compliance (wallets expect these events)

#### The Transfer Function
```solidity
function transfer(address _to, uint256 _value) public returns (bool success)
```
- `public`: Anyone can call this function
- `returns (bool)`: Returns true if successful
- `require()`: Enforces conditions; reverts if condition is false

#### The Approve/TransferFrom Pattern
```solidity
approve(spender, amount)  // Owner authorizes spender
transferFrom(from, to, amount)  // Spender moves tokens
```
This two-step pattern enables:
- Delegated transfers (spender acts on owner's behalf)
- Smart contracts interacting with tokens
- Decentralized finance (DeFi) protocols

### Code Structure

The contract is organized into sections:
1. **Token Metadata**: Name, symbol, decimals, totalSupply
2. **State Variables**: Mappings for balances and allowances
3. **Events**: Transfer and Approval events
4. **Constructor**: Initialization with initial supply
5. **Transfer Functions**: transfer() and transferFrom()
6. **Approval Functions**: approve()
7. **View Functions**: Helper functions for querying data

Each section is clearly marked with comments for easy navigation.

## 📖 Learning Outcomes

Upon completing this project, you will understand:

### Smart Contract Fundamentals
- ✅ How to write and deploy smart contracts
- ✅ State variables and their persistence on blockchain
- ✅ Functions and visibility modifiers (public, view, etc.)
- ✅ The require() statement for input validation

### Token Concepts
- ✅ How cryptocurrency tokens are represented in code
- ✅ Token supply, decimals, and representation
- ✅ Balance tracking using mappings
- ✅ Token transfers and the mechanics behind them

### ERC-20 Standard
- ✅ The purpose and importance of standards
- ✅ The five core ERC-20 functions
- ✅ How events provide transparency
- ✅ Why the approve/transferFrom pattern exists

### Smart Contract Interactions
- ✅ How functions change contract state
- ✅ How to emit events for logging
- ✅ Input validation and error handling
- ✅ Return values and boolean success indicators

### Blockchain Principles
- ✅ How code execution is transparent and immutable
- ✅ How transactions update state consistently
- ✅ The atomic nature of transactions
- ✅ Gas and execution costs (though not directly in this browser environment)

## ⚠️ Common Mistakes to Avoid

### 1. Forgetting to Emit Events
**❌ Wrong:**
```solidity
function transfer(address _to, uint256 _value) public returns (bool) {
    balanceOf[msg.sender] -= _value;
    balanceOf[_to] += _value;
    return true;
    // Missing: emit Transfer(msg.sender, _to, _value);
}
```

**✅ Right:**
```solidity
function transfer(address _to, uint256 _value) public returns (bool) {
    balanceOf[msg.sender] -= _value;
    balanceOf[_to] += _value;
    emit Transfer(msg.sender, _to, _value);  // Event emitted!
    return true;
}
```

**Why**: Events are how users and applications track token movements. Without events, transfers happen but no one is notified.

### 2. Not Validating Zero Address
**❌ Wrong:**
```solidity
function transfer(address _to, uint256 _value) public returns (bool) {
    balanceOf[msg.sender] -= _value;
    balanceOf[_to] += _value;  // What if _to is address(0)?
    emit Transfer(msg.sender, _to, _value);
    return true;
}
```

**✅ Right:**
```solidity
function transfer(address _to, uint256 _value) public returns (bool) {
    require(_to != address(0), "Cannot transfer to zero address");
    balanceOf[msg.sender] -= _value;
    balanceOf[_to] += _value;
    emit Transfer(msg.sender, _to, _value);
    return true;
}
```

**Why**: address(0) is like a "null" address. Sending tokens there burns them (they're lost forever). Validation prevents accidental burns.

### 3. Not Checking Sufficient Balance
**❌ Wrong:**
```solidity
function transfer(address _to, uint256 _value) public returns (bool) {
    balanceOf[msg.sender] -= _value;  // Underflow!
    balanceOf[_to] += _value;
    emit Transfer(msg.sender, _to, _value);
    return true;
}
```

**✅ Right:**
```solidity
function transfer(address _to, uint256 _value) public returns (bool) {
    require(balanceOf[msg.sender] >= _value, "Insufficient balance");
    balanceOf[msg.sender] -= _value;
    balanceOf[_to] += _value;
    emit Transfer(msg.sender, _to, _value);
    return true;
}
```

**Why**: In Solidity 0.8.x, subtracting too much causes a revert (error), but in older versions it causes underflow (wrap around to huge numbers). Always check before subtracting.

### 4. Forgetting to Update Allowance in TransferFrom
**❌ Wrong:**
```solidity
function transferFrom(address _from, address _to, uint256 _value) public returns (bool) {
    require(allowance[_from][msg.sender] >= _value, "Insufficient allowance");
    balanceOf[_from] -= _value;
    balanceOf[_to] += _value;
    // Missing: allowance[_from][msg.sender] -= _value;
    emit Transfer(_from, _to, _value);
    return true;
}
```

**✅ Right:**
```solidity
function transferFrom(address _from, address _to, uint256 _value) public returns (bool) {
    require(allowance[_from][msg.sender] >= _value, "Insufficient allowance");
    balanceOf[_from] -= _value;
    balanceOf[_to] += _value;
    allowance[_from][msg.sender] -= _value;  // Update allowance!
    emit Transfer(_from, _to, _value);
    return true;
}
```

**Why**: If you don't decrease the allowance, the spender could transfer the same amount multiple times.

### 5. Incorrect Decimals
**❌ Wrong:**
```solidity
uint8 public decimals = 8;  // Bitcoin-style
```

**✅ Right:**
```solidity
uint8 public decimals = 18;  // Ethereum standard
```

**Why**: 18 decimals is the Ethereum standard. Using 8 makes your token incompatible with wallets and exchanges that expect 18 decimals.

### 6. Not Validating Spender in Approve
**❌ Wrong:**
```solidity
function approve(address _spender, uint256 _value) public returns (bool) {
    allowance[msg.sender][_spender] = _value;
    emit Approval(msg.sender, _spender, _value);
    return true;
    // What if _spender is address(0)?
}
```

**✅ Right:**
```solidity
function approve(address _spender, uint256 _value) public returns (bool) {
    require(_spender != address(0), "Cannot approve zero address");
    allowance[msg.sender][_spender] = _value;
    emit Approval(msg.sender, _spender, _value);
    return true;
}
```

**Why**: You should never approve address(0) to spend your tokens.

## 🔒 Security Considerations

### For Learning
This contract is designed for educational purposes. It's intentionally simple to focus on ERC-20 concepts. For production use, consider:

### Additional Security Features
- **Event Logs**: We emit events so all transactions can be tracked and verified
- **Input Validation**: We check for zero addresses and sufficient balances
- **Atomic Operations**: Transfers are all-or-nothing (no partial failures)

### Reentrancy
This token doesn't have reentrancy vulnerabilities because:
- We don't make external calls within state-changing functions
- We don't transfer ETH or call untrusted contracts

### Integer Overflow/Underflow
Solidity 0.8.x automatically checks for overflow/underflow, so:
- Can't accidentally create tokens by going negative
- Can't cause unintended wrapping of numbers

### Best Practices Included
1. ✅ State changes before external calls (not applicable here)
2. ✅ Input validation with clear error messages
3. ✅ Events for transparency
4. ✅ Checks-Effects-Interactions pattern (state first, then events)

## 🎓 Further Learning

After mastering this basic ERC-20, explore:

1. **ERC-20 Extensions**:
   - `increaseAllowance()` and `decreaseAllowance()` for safer approval changes
   - `transferOwnership()` for admin functions

2. **Advanced Features**:
   - Burnable tokens (allow token destruction)
   - Mintable tokens (create new tokens)
   - Pausable tokens (emergency stops)
   - Voting tokens (governance)

3. **Security**:
   - Security audits
   - Formal verification
   - Reentrancy protection

4. **DeFi Interactions**:
   - Swapping tokens on DEXs
   - Staking tokens
   - Liquidity pools

## 📞 Questions?

Common questions:

**Q: Can I change the token name/symbol after deployment?**
A: No, this contract doesn't allow changes. You could modify the contract to add owner-based mutability, but immutability is often preferred.

**Q: Why 18 decimals?**
A: It's the Ethereum standard because ETH itself has 18 decimals. This ensures compatibility.

**Q: What happens to tokens sent to the contract itself?**
A: They'd be stuck (this contract doesn't have a withdrawal function). This is why zero-address validation is important.

**Q: Is this ready for production?**
A: No, this is for learning. Production tokens need security audits and additional features.

## 📄 License

This smart contract is released under the MIT License - see the contract file for details.

---

**Happy Token Building! 🚀**

Created for blockchain education. May your tokens multiply and your code compile error-free!
