// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title MyToken
 * @dev A simple ERC-20 token implementation for learning purposes
 * 
 * This contract implements the ERC-20 standard for cryptocurrency tokens.
 * ERC-20 is the most common token standard on Ethereum, used by thousands
 * of tokens including USDT, LINK, and many others.
 */
contract MyToken {
    
    // ==================== TOKEN METADATA ====================
    
    /// @dev Token name (e.g., "MyToken")
    string public name = "MyToken";
    
    /// @dev Token symbol/ticker (e.g., "MTK")
    string public symbol = "MTK";
    
    /// @dev Number of decimal places for token amounts
    /// 18 decimals is the standard in the Ethereum ecosystem
    /// This means 1 token = 10^18 smallest units
    uint8 public decimals = 18;
    
    /// @dev Total number of tokens in existence
    uint256 public totalSupply;
    
    
    // ==================== STATE VARIABLES ====================
    
    /// @dev Mapping to track how many tokens each address owns
    /// address => token balance
    mapping(address => uint256) public balanceOf;
    
    /// @dev Mapping to track token allowances
    /// owner => (spender => allowed amount)
    /// This allows an owner to approve a spender to transfer tokens on their behalf
    mapping(address => mapping(address => uint256)) public allowance;
    
    
    // ==================== EVENTS ====================
    
    /// @dev Emitted when tokens are transferred (including minting during deployment)
    /// @param from Address sending the tokens (or 0x0 if minting)
    /// @param to Address receiving the tokens
    /// @param value Amount of tokens transferred
    event Transfer(address indexed from, address indexed to, uint256 value);
    
    /// @dev Emitted when an owner approves a spender to transfer tokens
    /// @param owner Address that owns the tokens
    /// @param spender Address being approved to spend tokens
    /// @param value Amount of tokens approved for spending
    event Approval(address indexed owner, address indexed spender, uint256 value);
    
    
    // ==================== CONSTRUCTOR ====================
    
    /**
     * @dev Initializes the token with a specified total supply
     * All tokens are minted to the contract creator (msg.sender)
     * 
     * @param _totalSupply The initial total supply of tokens (in smallest units)
     * 
     * Example: To create 1 million tokens with 18 decimals:
     * Pass: 1000000000000000000000000
     */
    constructor(uint256 _totalSupply) {
        // Set the total supply
        totalSupply = _totalSupply;
        
        // Assign all tokens to the contract creator (owner)
        balanceOf[msg.sender] = _totalSupply;
        
        // Emit Transfer event to show tokens were created
        // Using address(0) as "from" indicates token minting/creation
        emit Transfer(address(0), msg.sender, _totalSupply);
    }
    
    
    // ==================== TRANSFER FUNCTIONS ====================
    
    /**
     * @dev Transfers tokens from the caller to a recipient
     * The caller must have a sufficient balance
     * 
     * @param _to The address to receive the tokens
     * @param _value The amount of tokens to transfer
     * @return success Returns true if transfer was successful
     * 
     * Requirements:
     * - Recipient (_to) cannot be the zero address (0x0)
     * - Caller must have at least _value tokens
     */
    function transfer(address _to, uint256 _value) public returns (bool success) {
        // Validate that recipient is not the zero address
        // We check this to prevent accidentally burning tokens
        require(_to != address(0), "Cannot transfer to zero address");
        
        // Validate that the caller has sufficient balance
        require(balanceOf[msg.sender] >= _value, "Insufficient balance");
        
        // Subtract tokens from sender's balance
        balanceOf[msg.sender] -= _value;
        
        // Add tokens to recipient's balance
        balanceOf[_to] += _value;
        
        // Emit Transfer event to log this transaction
        emit Transfer(msg.sender, _to, _value);
        
        return true;
    }
    
    /**
     * @dev Transfers tokens from one address to another using a pre-approved allowance
     * This is the key function that enables the approve/transferFrom pattern
     * 
     * @param _from The address to transfer tokens FROM
     * @param _to The address to transfer tokens TO
     * @param _value The amount of tokens to transfer
     * @return success Returns true if transfer was successful
     * 
     * Requirements:
     * - Recipient (_to) cannot be the zero address
     * - _from must have at least _value tokens
     * - msg.sender must be approved to spend at least _value tokens from _from
     */
    function transferFrom(address _from, address _to, uint256 _value) public returns (bool success) {
        // Validate that recipient is not the zero address
        require(_to != address(0), "Cannot transfer to zero address");
        
        // Validate that the owner (_from) has sufficient balance
        require(balanceOf[_from] >= _value, "Insufficient balance");
        
        // Validate that the caller has been approved to spend enough tokens
        require(allowance[_from][msg.sender] >= _value, "Insufficient allowance");
        
        // Subtract tokens from owner's balance
        balanceOf[_from] -= _value;
        
        // Add tokens to recipient's balance
        balanceOf[_to] += _value;
        
        // Decrease the caller's allowance
        // This prevents the spender from using the same approval twice
        allowance[_from][msg.sender] -= _value;
        
        // Emit Transfer event to log this transaction
        emit Transfer(_from, _to, _value);
        
        return true;
    }
    
    
    // ==================== APPROVAL FUNCTIONS ====================
    
    /**
     * @dev Approves a spender to transfer tokens on your behalf
     * The spender can then use transferFrom() to move your tokens
     * 
     * @param _spender The address being approved to spend your tokens
     * @param _value The maximum amount of tokens the spender can transfer
     * @return success Returns true if approval was successful
     * 
     * Note: If you want to change an existing approval, it's best to first
     * call approve(_spender, 0) to clear the old allowance, then call
     * approve(_spender, newAmount) to set the new one. This prevents a race condition.
     * 
     * Requirements:
     * - Spender cannot be the zero address
     */
    function approve(address _spender, uint256 _value) public returns (bool success) {
        // Validate that spender is not the zero address
        require(_spender != address(0), "Cannot approve zero address");
        
        // Set the allowance for the spender
        // This overwrites any previous allowance
        allowance[msg.sender][_spender] = _value;
        
        // Emit Approval event to log this authorization
        emit Approval(msg.sender, _spender, _value);
        
        return true;
    }
    
    
    // ==================== VIEW/HELPER FUNCTIONS ====================
    
    /**
     * @dev Gets the token balance for an address
     * This function is already provided by the public balanceOf mapping,
     * but we include it here for clarity and ERC-20 compatibility
     * 
     * @param _owner The address to check the balance of
     * @return balance The token balance of the address
     */
    function getBalance(address _owner) public view returns (uint256 balance) {
        return balanceOf[_owner];
    }
    
    /**
     * @dev Gets the current allowance for a spender
     * This shows how many tokens a spender can transfer on behalf of an owner
     * 
     * @param _owner The token owner
     * @param _spender The approved spender
     * @return remaining The amount of tokens the spender can still transfer
     */
    function getAllowance(address _owner, address _spender) public view returns (uint256 remaining) {
        return allowance[_owner][_spender];
    }
    
    /**
     * @dev Gets comprehensive token information
     * Useful for wallets and exchanges to display token details
     * 
     * @return Token name
     * @return Token symbol
     * @return Number of decimals
     * @return Total supply
     */
    function getTokenInfo() public view returns (string memory, string memory, uint8, uint256) {
        return (name, symbol, decimals, totalSupply);
    }
}
