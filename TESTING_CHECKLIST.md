# ERC-20 Token Testing Checklist

Complete this checklist as you test your MyToken smart contract in RemixIDE.

---

## ✅ Pre-Deployment Checklist

- [ ] Opened https://remix.ethereum.org/
- [ ] Created file `MyToken.sol` in contracts folder
- [ ] Copied complete contract code from `contracts/MyToken.sol`
- [ ] Pasted code into MyToken.sol file in Remix
- [ ] Solidity Compiler version selected (0.8.x)
- [ ] Clicked "Compile MyToken.sol"
- [ ] ✅ **Green checkmark** appears (successful compilation)
- [ ] No error messages in compiler output
- [ ] Switched to "Deploy & Run Transactions" tab
- [ ] Selected "JavaScript VM" as environment
- [ ] Confirmed contract "MyToken" is selected in dropdown

---

## ✅ Deployment Checklist

- [ ] Constructor parameter field is visible
- [ ] Entered total supply: `1000000000000000000000000` (1 million with 18 decimals)
- [ ] Clicked red/orange "Deploy" button
- [ ] Transaction executed (usually instant in JavaScript VM)
- [ ] "Deployed Contracts" section appeared at bottom
- [ ] MyToken contract listed with blue expand arrow
- [ ] Contract address is displayed (e.g., 0x5B9d4B04...)
- [ ] Contract can be expanded to show functions

---

## ✅ Test 1: Token Metadata

**Objective**: Verify token information is correctly set

### Test Steps:

- [ ] Expand deployed MyToken contract
- [ ] Click **"name"** button
- [ ] **Expected**: Returns "MyToken"
- [ ] **Actual**: ________________
- [ ] **Result**: ☐ PASS ☐ FAIL

- [ ] Click **"symbol"** button
- [ ] **Expected**: Returns "MTK"
- [ ] **Actual**: ________________
- [ ] **Result**: ☐ PASS ☐ FAIL

- [ ] Click **"decimals"** button
- [ ] **Expected**: Returns 18
- [ ] **Actual**: ________________
- [ ] **Result**: ☐ PASS ☐ FAIL

- [ ] Click **"totalSupply"** button
- [ ] **Expected**: Returns 1000000000000000000000000
- [ ] **Actual**: ________________
- [ ] **Result**: ☐ PASS ☐ FAIL

### Test 1 Status: ☐ ALL PASS ☐ SOME FAILED

**Notes**: ________________________________________________________________

---

## ✅ Test 2: Initial Balance

**Objective**: Verify token creator received all tokens

### Test Setup:
- [ ] Copied your account address from "Account" dropdown
- [ ] Noted current account (should be first account)

### Test Steps:

- [ ] Click **"balanceOf"** function
- [ ] Pasted your address in the input field
- [ ] Clicked "balanceOf" button
- [ ] **Expected**: Shows 1000000000000000000000000
- [ ] **Actual**: ________________
- [ ] **Result**: ☐ PASS ☐ FAIL

### Verification:
- [ ] Your balance equals total supply
- [ ] No other account has any tokens yet

### Test 2 Status: ☐ PASS ☐ FAIL

**Notes**: ________________________________________________________________

---

## ✅ Test 3: Simple Transfer

**Objective**: Test direct token transfer between accounts

### Test Setup:
- [ ] Noted your starting balance
- [ ] Selected different account from "Account" dropdown
- [ ] Copied that account's address
- [ ] Called balanceOf on that account (should show 0)

### Transfer Execution:
- [ ] Clicked **"transfer"** function (red/orange button)
- [ ] Entered recipient address in `_to` field
- [ ] Entered transfer amount `100000000000000000000` (100 tokens) in `_value` field
- [ ] Clicked "transfer" button
- [ ] Transaction executed successfully

### Transfer Verification:
- [ ] ✅ Transaction shows in console
- [ ] ✅ Transfer event appears in logs
- [ ] **From address**: ________________
- [ ] **To address**: ________________
- [ ] **Value transferred**: ________________

### Balance Verification:

**Sender's New Balance**:
- [ ] Clicked balanceOf
- [ ] Entered original address
- [ ] **Expected**: 900000000000000000000 (1M - 100)
- [ ] **Actual**: ________________
- [ ] **Result**: ☐ CORRECT ☐ INCORRECT

**Recipient's New Balance**:
- [ ] Clicked balanceOf
- [ ] Entered recipient address
- [ ] **Expected**: 100000000000000000000 (100 tokens)
- [ ] **Actual**: ________________
- [ ] **Result**: ☐ CORRECT ☐ INCORRECT

### Test 3 Status: ☐ PASS ☐ FAIL

**Notes**: ________________________________________________________________

---

## ✅ Test 4: Approve and TransferFrom

**Objective**: Test the approve/transferFrom delegation pattern

### Setup Accounts:
- [ ] **Account A**: Original account with tokens (your deployment account)
- [ ] **Account B**: Second account (to be approved spender)
- [ ] **Account C**: Third account (to receive tokens in transferFrom)

### Step 1 - Approve Account B:
- [ ] Switched to Account A
- [ ] Clicked **"approve"** function
- [ ] Entered Account B address in `_spender` field
- [ ] Entered `500000000000000000000` (500 tokens) in `_value` field
- [ ] Clicked "approve" button
- [ ] ✅ Transaction executed

### Step 2 - Verify Approval:
- [ ] Clicked **"allowance"** function
- [ ] Entered Account A address in `_owner` field
- [ ] Entered Account B address in `_spender` field
- [ ] **Expected**: 500000000000000000000
- [ ] **Actual**: ________________
- [ ] **Result**: ☐ CORRECT ☐ INCORRECT

### Step 3 - Switch to Account B:
- [ ] Clicked "Account" dropdown
- [ ] Selected Account B
- [ ] ✅ Confirmed Account B is now active

### Step 4 - Execute TransferFrom:
- [ ] Clicked **"transferFrom"** function
- [ ] Entered Account A address in `_from` field
- [ ] Entered Account C address in `_to` field
- [ ] Entered `200000000000000000000` (200 tokens) in `_value` field
- [ ] Clicked "transferFrom" button
- [ ] ✅ Transaction executed

### Step 5 - Verify Results:

**Account A Balance** (should decrease by 200):
- [ ] Clicked balanceOf, entered Account A
- [ ] **Expected**: 700000000000000000000 (900 - 200)
- [ ] **Actual**: ________________
- [ ] **Result**: ☐ CORRECT ☐ INCORRECT

**Account C Balance** (should increase by 200):
- [ ] Clicked balanceOf, entered Account C
- [ ] **Expected**: 200000000000000000000
- [ ] **Actual**: ________________
- [ ] **Result**: ☐ CORRECT ☐ INCORRECT

**Remaining Allowance** (should be 300):
- [ ] Clicked allowance
- [ ] Entered Account A as owner, Account B as spender
- [ ] **Expected**: 300000000000000000000 (500 - 200)
- [ ] **Actual**: ________________
- [ ] **Result**: ☐ CORRECT ☐ INCORRECT

### Test 4 Status: ☐ PASS ☐ FAIL

**Notes**: ________________________________________________________________

---

## ✅ Test 5: Error Handling - Insufficient Balance

**Objective**: Verify transfers are rejected when sender lacks tokens

### Test Setup:
- [ ] Selected Account C (should have low balance from previous test)
- [ ] Selected another account to receive tokens

### Test Execution:
- [ ] Clicked **"transfer"** function
- [ ] Entered recipient address
- [ ] Entered `2000000000000000000000000` (2 million tokens)
- [ ] Clicked "transfer" button

### Expected Result:
- [ ] ❌ Transaction **FAILED**
- [ ] Error message shows: "Insufficient balance"
- [ ] **Actual error message**: ________________

### Verification:
- [ ] Sender's balance did NOT change
- [ ] Recipient's balance did NOT change
- [ ] No Transfer event in logs

### Test 5 Status: ☐ PASS ☐ FAIL

**Notes**: ________________________________________________________________

---

## ✅ Test 6: Error Handling - Zero Address

**Objective**: Verify tokens cannot be sent to zero address

### Test Setup:
- [ ] Using an account with sufficient balance
- [ ] Zero address ready: `0x0000000000000000000000000000000000000000`

### Test Execution:
- [ ] Clicked **"transfer"** function
- [ ] Entered zero address in `_to` field
- [ ] Entered `1000000000000000000` (1 token) in `_value` field
- [ ] Clicked "transfer" button

### Expected Result:
- [ ] ❌ Transaction **FAILED**
- [ ] Error message shows: "Cannot transfer to zero address"
- [ ] **Actual error message**: ________________

### Verification:
- [ ] Sender's balance did NOT change
- [ ] No Transfer event in logs

### Test 6 Status: ☐ PASS ☐ FAIL

**Notes**: ________________________________________________________________

---

## ✅ Test 7: Error Handling - Insufficient Allowance

**Objective**: Verify transferFrom respects allowance limits

### Test Setup:
- [ ] **Account A**: Has tokens
- [ ] **Account B**: Will be spender
- [ ] Account A approves B for only `100000000000000000000` (100 tokens)

### Test Execution:
- [ ] In Account A: Called approve(Account B, 100 tokens)
- [ ] ✅ Approval succeeded
- [ ] Switched to Account B
- [ ] Clicked **"transferFrom"** function
- [ ] Entered Account A as `_from`
- [ ] Entered new account as `_to`
- [ ] Entered `200000000000000000000` (200 tokens - exceeds 100 approved) in `_value`
- [ ] Clicked "transferFrom" button

### Expected Result:
- [ ] ❌ Transaction **FAILED**
- [ ] Error message shows: "Insufficient allowance"
- [ ] **Actual error message**: ________________

### Verification:
- [ ] Account A's balance did NOT change
- [ ] Recipient's balance did NOT change
- [ ] Allowance did NOT decrease
- [ ] No Transfer event in logs

### Test 7 Status: ☐ PASS ☐ FAIL

**Notes**: ________________________________________________________________

---

## ✅ Test 8: Additional Transfer

**Objective**: Verify multiple transfers work correctly

### Test Execution:
- [ ] Selected Account A (original creator account)
- [ ] Performed transfer to 3 different accounts
- [ ] Each transfer: `100000000000000000000` (100 tokens)

**Transfer 1**:
- [ ] To: ________________
- [ ] Amount: 100 tokens
- [ ] ✅ Successful

**Transfer 2**:
- [ ] To: ________________
- [ ] Amount: 100 tokens
- [ ] ✅ Successful

**Transfer 3**:
- [ ] To: ________________
- [ ] Amount: 100 tokens
- [ ] ✅ Successful

### Balance Verification:
- [ ] Account A balance decreased by 300
- [ ] Each recipient has 100 tokens
- [ ] Total of all balances = Total Supply

### Test 8 Status: ☐ PASS ☐ FAIL

**Notes**: ________________________________________________________________

---

## 📊 Overall Test Summary

### Test Results:

| Test | Objective | Status |
|------|-----------|--------|
| 1 | Metadata | ☐ PASS ☐ FAIL |
| 2 | Initial Balance | ☐ PASS ☐ FAIL |
| 3 | Simple Transfer | ☐ PASS ☐ FAIL |
| 4 | Approve/TransferFrom | ☐ PASS ☐ FAIL |
| 5 | Insufficient Balance | ☐ PASS ☐ FAIL |
| 6 | Zero Address | ☐ PASS ☐ FAIL |
| 7 | Insufficient Allowance | ☐ PASS ☐ FAIL |
| 8 | Multiple Transfers | ☐ PASS ☐ FAIL |

### Overall Status:

- [ ] ✅ **ALL TESTS PASSED** - Token is working correctly!
- [ ] ⚠️ **SOME TESTS FAILED** - Review failures below

### Failed Test Details:

**Test(s) that failed**: ________________________________________________

**Error message(s)**: ____________________________________________________

**Probable cause(s)**: ___________________________________________________

**Resolution**: _________________________________________________________

---

## 🎯 Deployment Verification

- [ ] Contract compiles without errors
- [ ] Contract deploys successfully
- [ ] Contract address is displayed
- [ ] All functions are accessible
- [ ] All tests passed
- [ ] Events are emitted correctly
- [ ] Balances are tracked accurately
- [ ] Error validations work as expected

---

## 📸 Screenshots to Take

- [ ] Compilation success (green checkmark)
- [ ] Deployment screen showing contract address
- [ ] Token metadata (name, symbol, decimals, totalSupply)
- [ ] Successful transfer transaction
- [ ] Transfer event in logs
- [ ] Balance verification before and after transfer
- [ ] Error message for zero address rejection
- [ ] Allowance verification
- [ ] Final balances showing conservation of tokens

---

## 🏁 Final Checklist

- [ ] All 8 tests passed
- [ ] Code compiles without warnings
- [ ] All functions are accessible
- [ ] Events are properly emitted
- [ ] Input validation works
- [ ] Error messages are clear
- [ ] Documentation is complete
- [ ] Project ready for deployment/submission

---

## ✨ Success!

If all checkboxes above are checked, you have successfully:

✅ Created a working ERC-20 token smart contract  
✅ Deployed it to a local blockchain (JavaScript VM)  
✅ Tested all core functionality  
✅ Verified error handling  
✅ Demonstrated understanding of the ERC-20 standard  

**Your ERC-20 token is ready for use!** 🚀

---

**Date Tested**: ________________  
**Tested By**: ________________  
**Notes**: ________________________________________________________________

---

For questions or issues, refer to:
- **README.md** - Comprehensive documentation
- **DEPLOYMENT_GUIDE.md** - Detailed deployment and testing steps
- **QUICK_REFERENCE.md** - Quick answers to common questions
- **LEARNING.md** - Detailed explanations and learning reflections
