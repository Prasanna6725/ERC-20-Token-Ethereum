# MyToken ERC-20 Quick Reference

## 📋 Token Specifications

| Property | Value |
|----------|-------|
| Name | MyToken |
| Symbol | MTK |
| Decimals | 18 |
| Total Supply | Configurable (1,000,000 recommended) |
| Standard | ERC-20 |
| Solidity Version | 0.8.0+ |
| License | MIT |

## 🎯 5-Minute Quick Start

### 1. Open RemixIDE (2 minutes)
```
https://remix.ethereum.org/
```

### 2. Create and Paste Contract (2 minutes)
- Create file: `MyToken.sol`
- Copy content from `contracts/MyToken.sol`
- Paste into Remix editor

### 3. Compile (30 seconds)
- Select Solidity Compiler tab
- Choose version 0.8.x
- Click "Compile MyToken.sol"
- ✅ Check for green checkmark

### 4. Deploy (30 seconds)
- Go to Deploy tab
- Select "JavaScript VM"
- Enter constructor: `1000000000000000000000000`
- Click "Deploy"

### ✅ Done! Your token is live!

---

## 💻 Function Quick Reference

### Query Functions (Read-Only)

```solidity
// Get token balance
balanceOf(address owner) → uint256

// Get total tokens
totalSupply() → uint256

// Get remaining approval
allowance(address owner, address spender) → uint256

// Get token info
name() → "MyToken"
symbol() → "MTK"
decimals() → 18
```

### State-Changing Functions

```solidity
// Send your tokens
transfer(address to, uint256 amount) → bool

// Give permission
approve(address spender, uint256 amount) → bool

// Send on behalf of owner
transferFrom(address from, address to, uint256 amount) → bool
```

---

## 🔢 Common Values

### Token Amount Examples

With 18 decimals:

| Display Amount | Smallest Units |
|---|---|
| 0.001 | 1000000000000000 |
| 0.1 | 100000000000000000 |
| 1 | 1000000000000000000 |
| 10 | 10000000000000000000 |
| 100 | 100000000000000000000 |
| 1,000 | 1000000000000000000000 |
| 1,000,000 | 1000000000000000000000000 |

**Formula**: `DisplayAmount × 10^18 = SmallestUnits`

### Initial Supply Options

```solidity
1 token:                1000000000000000000
10 tokens:              10000000000000000000
100 tokens:             100000000000000000000
1,000 tokens:           1000000000000000000000
1,000,000 tokens:       1000000000000000000000000
1,000,000,000 tokens:   1000000000000000000000000000
```

---

## 🧪 Testing Checklist

```
□ Check name = "MyToken"
□ Check symbol = "MTK"
□ Check decimals = 18
□ Check totalSupply = your configured amount
□ Check balanceOf(myAddress) = totalSupply
□ Test transfer to another account
□ Verify Transfer event emitted
□ Test approve and transferFrom
□ Try transfer to zero address (should fail)
□ Try transfer with insufficient balance (should fail)
□ Try transferFrom exceeding allowance (should fail)
```

---

## 🚨 Common Mistakes

| Mistake | Problem | Fix |
|---------|---------|-----|
| Wrong decimals | Token incompatible | Use 18 (Ethereum standard) |
| No zero address check | Tokens burned forever | Include validation |
| No events | No transaction log | Emit Transfer/Approval |
| Forgetting allowance decrease | Spender can transfer twice | Decrease in transferFrom |
| Wrong initial supply format | 0 tokens | Multiply by 10^18 |

---

## 🔑 Key Concepts

### What is a Mapping?
A key-value store (like a dictionary):
```solidity
balanceOf[0x123] = 1000  // Address 0x123 has 1000 tokens
```

### What is a Nested Mapping?
A 2D mapping (like a spreadsheet):
```solidity
allowance[owner][spender] = 500  // Owner approved spender for 500
```

### What is msg.sender?
The address that called the function:
```solidity
function transfer(address to, uint256 amount) {
    // msg.sender is the one who called this function
    balanceOf[msg.sender] -= amount;
}
```

### What is address(0)?
Special "null" address - tokens here are lost forever:
```solidity
require(_to != address(0));  // Prevent transfers to address(0)
```

### What is an Event?
A log entry recorded on blockchain:
```solidity
emit Transfer(from, to, amount);  // Creates searchable log
```

---

## 📊 What Happens During Transfer

```
User calls: transfer(0x123, 100)
        ↓
Check: Is recipient not address(0)? ✓
        ↓
Check: Do I have 100+ tokens? ✓
        ↓
Update: My balance -= 100
Update: Their balance += 100
        ↓
Emit: Transfer event
        ↓
Return: true
```

---

## 🔍 What Happens During TransferFrom

```
Owner approved Spender for 500 tokens

Spender calls: transferFrom(Owner, NewPerson, 200)
        ↓
Check: Is NewPerson not address(0)? ✓
Check: Does Owner have 200 tokens? ✓
Check: Is my allowance ≥ 200? ✓
        ↓
Update: Owner's balance -= 200
Update: NewPerson's balance += 200
Update: My allowance -= 200 (now only 300 left)
        ↓
Emit: Transfer event
        ↓
Return: true
```

---

## 📱 Using Your Token

### In MetaMask (on mainnet/testnet):

1. Deploy to real network (Goerli, Sepolia, etc.)
2. Copy contract address
3. In MetaMask: Import Token
4. Paste contract address
5. Token appears in your wallet

### Sending to Others:

```
Use: transfer(recipientAddress, amount)

Example:
transfer("0x1234567890123456789012345678901234567890", 1000000000000000000)
// Sends 1 token
```

### Approving DeFi Protocols:

```
Use: approve(protocolAddress, amount)

Example:
approve("0x9999999999999999999999999999999999999999", 1000000000000000000)
// Allows protocol to spend 1 token
```

---

## 🎓 Learning Path

**Beginner:**
- [ ] Deploy to JavaScript VM
- [ ] Test basic transfer
- [ ] Understand balance tracking
- [ ] Check token metadata

**Intermediate:**
- [ ] Test approve/transferFrom
- [ ] Understand allowance pattern
- [ ] Check event logs
- [ ] Test error cases

**Advanced:**
- [ ] Deploy to testnet with MetaMask
- [ ] Verify contract on block explorer
- [ ] Understand gas costs
- [ ] Add advanced features (burn, mint)

---

## 📚 Files in This Project

| File | Purpose |
|------|---------|
| `contracts/MyToken.sol` | The complete smart contract |
| `README.md` | Comprehensive documentation |
| `DEPLOYMENT_GUIDE.md` | Step-by-step deployment and testing |
| `LEARNING.md` | Learning reflections and explanations |
| `SUBMISSION_SUMMARY.md` | Project completion summary |
| `QUICK_REFERENCE.md` | This file - quick answers |

---

## 🔗 Important Links

- **RemixIDE**: https://remix.ethereum.org/
- **Ethereum Docs**: https://ethereum.org/en/developers/
- **Solidity Docs**: https://docs.soliditylang.org/
- **ERC-20 Standard**: https://eips.ethereum.org/EIPS/eip-20

---

## 🎯 Success Criteria

Your token is working correctly if:

✅ Contract compiles without errors  
✅ Deployment succeeds  
✅ All test scenarios pass  
✅ Events are emitted  
✅ Balances are tracked correctly  
✅ Transfer restrictions are enforced  
✅ Approval system works  

---

## 💡 Pro Tips

1. **Always test on JavaScript VM first** - It's free, instant, and no setup needed
2. **Copy addresses carefully** - One wrong character breaks everything
3. **Remember decimals** - Multiply display amounts by 10^18
4. **Save your contract address** - You'll need it for interactions
5. **Test edge cases** - Zero address, insufficient balance, etc.
6. **Check events** - They prove transactions actually happened
7. **Keep error messages** - They help users understand what went wrong

---

## ❓ Frequently Asked Questions

**Q: Can I change token name after deployment?**
A: No, this contract doesn't allow changes. Deploy a new contract if needed.

**Q: What if I lose my contract address?**
A: Check Remix Deployed Contracts section or remix.ethereum.org file history.

**Q: Can I deploy to mainnet with this?**
A: Yes, but get a security audit first for real money.

**Q: Why 18 decimals?**
A: Ethereum standard. Ensures compatibility with wallets and exchanges.

**Q: What if I transfer to wrong address?**
A: Tokens are gone forever. Always double-check addresses.

**Q: Can I add more tokens later?**
A: No, supply is fixed. You could add a mint function in an updated version.

**Q: Is this the same as real tokens like USDT?**
A: Same standard (ERC-20), but simpler. Real tokens have more features.

---

## 📞 Getting Help

1. **Compilation issues?** → Check README.md
2. **Deployment failing?** → See DEPLOYMENT_GUIDE.md
3. **Need explanations?** → Read LEARNING.md
4. **Want examples?** → Check README.md usage section
5. **Stuck on testing?** → Follow DEPLOYMENT_GUIDE.md test steps

---

**Happy Token Building! 🚀**

You now have everything needed to deploy a professional ERC-20 token!
