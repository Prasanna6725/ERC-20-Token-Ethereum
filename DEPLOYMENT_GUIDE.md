# Deployment and Testing Guide for MyToken

## Quick Start Checklist

- [ ] Go to https://remix.ethereum.org/
- [ ] Create file `MyToken.sol`
- [ ] Copy contract code from `contracts/MyToken.sol`
- [ ] Compile with Solidity 0.8.x
- [ ] Select JavaScript VM environment
- [ ] Deploy with `1000000000000000000000000` as total supply
- [ ] Run all test scenarios

## Step-by-Step Deployment

### 1. Accessing RemixIDE

**What is RemixIDE?**
RemixIDE is an Integrated Development Environment for Solidity smart contracts, running entirely in your browser. No installation needed.

**Access Steps:**
1. Open your web browser (Chrome, Firefox, Safari, Edge)
2. Navigate to: https://remix.ethereum.org/
3. Wait 10-30 seconds for the interface to load
4. You should see a three-panel layout: File Explorer, Editor, and Compiler

**Interface Overview:**
- **Left Panel**: File explorer and plugin manager
- **Center Panel**: Code editor where you write Solidity
- **Right Panel**: Compiler, deployment, and transaction tabs
- **Bottom Panel**: Console showing output and errors

### 2. Creating the Contract File

**Method A: Using Remix UI**
1. Click the **File Explorer** tab (folder icon) if not already selected
2. Look for the "contracts" folder (or create one by right-clicking and selecting "New Folder")
3. Right-click on the "contracts" folder
4. Select "New File"
5. Name it: `MyToken.sol`
6. The new file will open in the editor

**Method B: Drag and Drop**
1. If you have the file saved locally, drag `MyToken.sol` from your file explorer
2. Drop it into the Remix File Explorer
3. The file will be automatically added

**File Creation Confirmation:**
- You should see `MyToken.sol` listed in the File Explorer
- The editor shows the code area ready for input
- File path appears at the top: typically something like `/contracts/MyToken.sol`

### 3. Pasting the Contract Code

1. Open the file `contracts/MyToken.sol` from this repository
2. Select all content (Ctrl+A or Cmd+A)
3. Copy (Ctrl+C or Cmd+C)
4. In Remix, click in the editor area of MyToken.sol
5. Select all existing content (Ctrl+A)
6. Paste the contract code (Ctrl+V or Cmd+V)

**Verification:**
- Code should be visible in the editor
- No error messages should appear initially
- You should see line numbers on the left

### 4. Configuring the Compiler

**Finding the Compiler Tab:**
1. Look at the right panel's tab bar
2. Click on the icon that looks like ":;" or similar (Solidity Compiler)
3. The compiler panel will open

**Compiler Settings:**

**Solidity Version:**
- Look for the "Compiler" dropdown at the top
- Current version shows (e.g., "0.8.0", "0.8.19")
- Click the dropdown
- Select any version **0.8.0 or higher**
- Recommended: 0.8.19 or latest 0.8.x

**Optimization:**
- You'll see "Optimization" checkbox
- Leave it **UNCHECKED** for clearer learning (production would optimize)
- This makes compiled code larger but easier to understand

**EVM Version:**
- Leave as default (usually "paris" or latest)
- This is about compatibility with different Ethereum versions

### 5. Compiling the Contract

**Compilation Process:**

1. In the Compiler tab, look for the **"Compile MyToken.sol"** button
2. Click the blue "Compile MyToken.sol" button (or press Ctrl+S)
3. The compiler will process your code

**Expected Results:**

**✅ Success:**
- Green checkmark appears next to "Solidity Compiler" in the tab
- Message shows: "Compiled successfully" or similar
- No error messages in the console
- You can proceed to deployment

**❌ Errors:**
- Red X appears next to "Solidity Compiler"
- Error messages appear in the panel
- Common errors:
  - Missing `;` at end of lines
  - Wrong Solidity version (`pragma solidity ^0.8.0;`)
  - Syntax errors in code

**Error Resolution:**
- Read the error message carefully - it shows the line number
- Check that line and surrounding code
- Compare with the provided contract
- Ensure all syntax is correct
- Try compiling again

### 6. Preparing for Deployment

**Switch to Deploy Tab:**
1. Right panel now shows compiler - click the **Deploy & Run Transactions** tab
2. It's usually the icon that looks like a play button or rocket ship
3. The deployment panel will open

**Environment Selection:**

**What is JavaScript VM?**
- A local blockchain running in your browser
- No real ETH or real blockchain needed
- Perfect for testing and learning
- Resets when you refresh the page

**Steps:**
1. Find the "Environment" dropdown at the top of the deploy panel
2. Click it
3. Select **"JavaScript VM"** (or "JavaScript VM (Paris)" or similar)
4. You'll see the environment change

**After Selection:**
- Account list appears below (test accounts with fake ETH)
- Gas limit appears (no real cost in JavaScript VM)
- You're ready to deploy

### 7. Deployment Configuration

**Constructor Parameters:**

The `MyToken` constructor requires one parameter: `_totalSupply`

**Understanding the Parameter:**

```
Total Supply = 1,000,000 tokens (human readable)
With 18 decimals, this becomes: 1,000,000,000,000,000,000,000,000 (smallest units)
```

**How to Calculate:**
```
Supply × (10^decimals) = Parameter value
1,000,000 × (10^18) = 1,000,000,000,000,000,000,000,000
```

**In RemixIDE:**
1. Find the "Deploy" section (below Environment dropdown)
2. The "MyToken" contract should be selected
3. You'll see a field for constructor parameters
4. Enter: `1000000000000000000000000`

**Parameter Options:**
- 1 million tokens: `1000000000000000000000000`
- 100 tokens: `100000000000000000000`
- 1000 tokens: `1000000000000000000000`
- 10,000 tokens: `10000000000000000000000`

Choose any amount you prefer.

### 8. Deploying the Contract

**Deployment Steps:**

1. **Verify Settings:**
   - Environment: "JavaScript VM" ✓
   - Contract: "MyToken" ✓
   - Constructor parameter: Filled in ✓

2. **Click Deploy Button:**
   - Find the red/orange "Deploy" button
   - Click it

3. **Transaction Confirmation:**
   - The button will briefly show activity
   - Transaction will process (usually instantly in JavaScript VM)

4. **Deployment Complete:**
   - Look at the bottom of the right panel
   - New section appears: "Deployed Contracts"
   - You'll see your MyToken contract listed
   - Shows a blue arrow to expand the contract

**Deployment Verification:**
```
Expected Display:
MyToken
  0x5B9d4B04...  [copy icon]  [delete icon]
```

The address (0x5B9d4B04...) is your contract's address on the JavaScript VM blockchain.

## Testing Your Token

### Test 1: Check Token Metadata

**Objective:** Verify that token information is correctly set

**Step 1: Check Name**
1. Expand the deployed MyToken contract
2. Find the **"name"** button
3. Click it
4. **Expected Result**: `"MyToken"`

**Step 2: Check Symbol**
1. Find the **"symbol"** button
2. Click it
3. **Expected Result**: `"MTK"`

**Step 3: Check Decimals**
1. Find the **"decimals"** button
2. Click it
3. **Expected Result**: `18`

**Step 4: Check Total Supply**
1. Find the **"totalSupply"** button
2. Click it
3. **Expected Result**: `1000000000000000000000000` (your configured amount)

**Test Status**: ✅ **PASS** if all values match expected results

---

### Test 2: Check Your Balance

**Objective:** Verify that the contract creator received all tokens

**Steps:**
1. In the Account dropdown at the top, find your current account (first one)
2. Click the copy icon next to it to copy your address
3. Find the **"balanceOf"** button in the contract
4. Paste your address in the input field next to balanceOf
5. Click the balanceOf button
6. **Expected Result**: The value shown is your total supply (1000000000000000000000000)

**Test Status**: ✅ **PASS** if balance equals total supply

---

### Test 3: Simple Transfer

**Objective:** Transfer tokens from your account to another account

**Preparation:**
1. Copy your current account address (for later verification)
2. Record the current balance using balanceOf

**Step 1: Select Recipient**
1. Click on the "Account" dropdown
2. Select a **different** account (second or third one)
3. Copy its address by clicking the copy icon

**Step 2: Transfer Tokens**
1. Click on the **"transfer"** function (red/orange button)
2. You'll see two input fields:
   - `_to`: The recipient address
   - `_value`: The amount to transfer

**Step 3: Fill in Parameters**

For `_to`:
- Paste the recipient address you copied

For `_value`:
- Use `100000000000000000000` for 100 tokens
- Or `1000000000000000000` for 1 token
- Choose any amount less than your total supply

**Step 4: Execute Transfer**
1. Click the red/orange "transfer" button
2. The transaction will execute
3. You'll see output in the console at the bottom

**Step 5: Verify Transaction**
1. Look at the console output (bottom of right panel)
2. You should see transaction details
3. Look for "from: 0x..." and "to: 0x..."

**Step 6: Check Events**
1. In the same transaction output, look for "logs"
2. Expand the logs section
3. You should see:
   ```
   Transfer
   from: 0x(your address)
   to: 0x(recipient address)
   value: (amount you transferred)
   ```

**Step 7: Verify Balances**

Check your balance:
1. Click balanceOf
2. Paste your address
3. **Expected**: Original balance - transferred amount

Check recipient balance:
1. Click balanceOf
2. Paste recipient address
3. **Expected**: Transferred amount

**Test Status**: ✅ **PASS** if:
- Balances changed correctly
- Transfer event was emitted
- Recipient received the tokens

---

### Test 4: Approve and TransferFrom

**Objective:** Test the approval and delegated transfer pattern

**Setup:**
- Account A: Your original account (has all tokens)
- Account B: Second account (will be approved spender)
- Account C: Third account (will receive tokens)

**Step 1: Approve Account B**

1. Make sure Account A is selected (your original account)
2. Click the **"approve"** function
3. Fill in parameters:
   - `_spender`: Account B's address (copy from Account dropdown)
   - `_value`: `500000000000000000000` (500 tokens)
4. Click "approve"
5. Verify the Approval event in the console

**Step 2: Check Allowance**

1. Click **"allowance"** function
2. Fill in:
   - `_owner`: Account A's address
   - `_spender`: Account B's address
3. Click "allowance"
4. **Expected Result**: `500000000000000000000` (the approved amount)

**Step 3: Switch to Account B**

1. Click on the "Account" dropdown
2. Select Account B (the second account)

**Step 4: Execute TransferFrom**

1. Click the **"transferFrom"** function
2. Fill in parameters:
   - `_from`: Account A's address
   - `_to`: Account C's address (third account)
   - `_value`: `200000000000000000000` (200 tokens - less than the 500 approved)
3. Click "transferFrom"
4. Transaction executes

**Step 5: Verify Transfer**

Check A's balance (should decrease):
1. Click balanceOf
2. Enter Account A's address
3. Should be less than before

Check C's balance (should increase):
1. Click balanceOf
2. Enter Account C's address
3. Should be 200 tokens

Check remaining allowance (should decrease):
1. Click allowance
2. Enter Account A as owner, Account B as spender
3. **Expected**: `300000000000000000000` (500 - 200 = 300)

**Test Status**: ✅ **PASS** if:
- All balances changed correctly
- Allowance decreased
- Transfer event was emitted
- TransferFrom succeeded

---

### Test 5: Error Handling - Insufficient Balance

**Objective:** Verify that transfers are rejected when sender lacks tokens

**Setup:**
- Use an account with known low balance
- Try to transfer more than they have

**Steps:**

1. Click on "Account" dropdown
2. Select Account C (should have low balance from previous test)
3. Find another account to receive tokens
4. Click **"transfer"**
5. Fill in:
   - `_to`: New account address
   - `_value`: `1000000000000000000000000` (1 million - more than they have)
6. Click "transfer"

**Expected Result:**
- Transaction **fails**
- Error message appears: "Insufficient balance"
- Balances do NOT change
- No Transfer event emitted

**Test Status**: ✅ **PASS** if transaction is rejected with error message

---

### Test 6: Error Handling - Zero Address

**Objective:** Verify that tokens cannot be sent to zero address

**Steps:**

1. Click **"transfer"**
2. Fill in:
   - `_to`: `0x0000000000000000000000000000000000000000` (zero address)
   - `_value`: `1000000000000000000` (1 token)
3. Click "transfer"

**Expected Result:**
- Transaction **fails**
- Error message: "Cannot transfer to zero address"
- Your balance does NOT change
- No Transfer event emitted

**Test Status**: ✅ **PASS** if transaction is rejected with error message

---

### Test 7: Error Handling - Insufficient Allowance

**Objective:** Verify that transferFrom is blocked if spender exceeds allowance

**Steps:**

1. Select Account A (the token holder)
2. Approve Account B for only `100000000000000000000` (100 tokens)
3. Switch to Account B
4. Click **"transferFrom"**
5. Fill in:
   - `_from`: Account A's address
   - `_to`: Any account
   - `_value`: `200000000000000000000` (200 tokens - more than the 100 approved)
6. Click "transferFrom"

**Expected Result:**
- Transaction **fails**
- Error message: "Insufficient allowance"
- Account A's balance does NOT change
- No Transfer event emitted

**Test Status**: ✅ **PASS** if transaction is rejected with error message

---

## Complete Test Summary

After running all tests, you should have:

| Test | Objective | Status |
|------|-----------|--------|
| 1. Metadata | Token info correctly set | ✅ PASS |
| 2. Balance | Initial supply assigned to creator | ✅ PASS |
| 3. Transfer | Direct token transfers work | ✅ PASS |
| 4. Approve/TransferFrom | Delegated transfers work | ✅ PASS |
| 5. Insufficient Balance | Rejected correctly | ✅ PASS |
| 6. Zero Address | Rejected correctly | ✅ PASS |
| 7. Insufficient Allowance | Rejected correctly | ✅ PASS |

**Overall Status**: ✅ **ALL TESTS PASSED** - Your ERC-20 token is working correctly!

## Troubleshooting

### Issue: Compilation Errors

**Error: "ParserError: Expected ';' but got..."**
- **Cause**: Missing semicolon
- **Fix**: Check the line number indicated, add semicolon

**Error: "TypeError: is not defined in this scope"**
- **Cause**: Wrong variable name or missing variable
- **Fix**: Check spelling, ensure variable is declared

**Error: "Wrong Solidity version"**
- **Cause**: Contract uses different pragma than compiler
- **Fix**: Change compiler to match pragma (e.g., select 0.8.x)

### Issue: Contract Won't Deploy

**Problem: Deploy button is grayed out**
- **Cause**: Contract hasn't compiled successfully
- **Fix**: Check compilation errors, fix them, recompile

**Problem: "Contract is not defined" error**
- **Cause**: Wrong contract selected in dropdown
- **Fix**: Ensure "MyToken" is selected in contract dropdown

**Problem: Constructor parameter field not appearing**
- **Cause**: Contract selected doesn't need parameters (wrong contract)
- **Fix**: Make sure MyToken is selected, not another contract

### Issue: Transaction Fails

**Error: "Insufficient balance"**
- **Cause**: Trying to transfer more tokens than you own
- **Fix**: Reduce transfer amount or use account with more tokens

**Error: "Cannot transfer to zero address"**
- **Cause**: Recipient address is all zeros (0x0000...)
- **Fix**: Use a valid address, copy from Account dropdown

**Error: "Insufficient allowance"**
- **Cause**: TransferFrom amount exceeds approved amount
- **Fix**: Either increase allowance or decrease transfer amount

**Error: "Internal JSON-RPC error"**
- **Cause**: JavaScript VM crash or browser issue
- **Fix**: Refresh page, redeploy contract

### Issue: Events Not Showing

**Problem: No events in transaction logs**
- **Cause**: Function didn't emit events
- **Fix**: Ensure contract code has `emit Transfer(...)` lines

**Problem: Wrong event data**
- **Cause**: Events emitted with incorrect parameters
- **Fix**: Review contract code, check parameter order

### Issue: Incorrect Balances

**Problem: Balance doesn't match expected**
- **Cause**: Wrong address, wrong token amount format
- **Fix**: Verify address is correct, check decimal calculation

**Problem: Balance shows 0 unexpectedly**
- **Cause**: Checking balance on never-used address
- **Fix**: This is correct - Solidity mappings default to 0

## Advanced Testing

### Testing with Different Token Amounts

Try deploying with different total supplies:
- Small supply: `1000000000000000000` (1 token with 18 decimals)
- Medium supply: `1000000000000000000000` (1000 tokens)
- Large supply: `1000000000000000000000000000000` (1 billion tokens)

Watch how decimals work with different supplies.

### Testing Multiple Transfers

1. Transfer tokens to 5 different accounts
2. Each account transfers to others
3. Verify total tokens remain constant (conservation of tokens)
4. Verify all balances add up to total supply

### Performance Testing

Try:
- 100 transfers in sequence
- Very large transfer amounts
- Very small transfer amounts (1 token unit)

RemixIDE handles all of these instantly!

## Next Steps

Once all tests pass:

1. **Document Your Results**
   - Take screenshots of each test
   - Record gas usage (not applicable for JavaScript VM but good to know)
   - Note any observations

2. **Deploy to Testnet** (optional)
   - Use MetaMask to deploy to Goerli or Sepolia testnet
   - Learn how real deployments work
   - See your contract on blockchain explorers

3. **Explore Advanced Features**
   - Add burnable token functionality
   - Add mintable token functionality
   - Add ownership/access control

4. **Learn More**
   - Read OpenZeppelin ERC-20 implementation
   - Study more complex token standards
   - Explore DeFi protocols using ERC-20

---

**Remember**: Testing is crucial in blockchain development. Always test thoroughly before deploying to real networks!
