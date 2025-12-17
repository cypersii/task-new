// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract UserRegistration {
    // Mapping to store user address to username
    mapping(address => string) private users;
    
    // Mapping to track if an address has registered
    mapping(address => bool) private registered;
    
    // Event emitted when a user registers
    event UserRegistered(address indexed user, string username);
    
    /**
     * @dev Register a user with their address and username
     * @param username The username to register
     */
    function register(string memory username) public {
        require(!registered[msg.sender], "User already registered");
        require(bytes(username).length > 0, "Username cannot be empty");
        
        users[msg.sender] = username;
        registered[msg.sender] = true;
        
        emit UserRegistered(msg.sender, username);
    }
    
    /**
     * @dev Retrieve the username of a registered user
     * @param userAddress The address of the user to look up
     * @return The username of the user
     */
    function getUsername(address userAddress) public view returns (string memory) {
        require(registered[userAddress], "User not registered");
        return users[userAddress];
    }
    
    /**
     * @dev Check if an address is registered
     * @param userAddress The address to check
     * @return True if the address is registered, false otherwise
     */
    function isRegistered(address userAddress) public view returns (bool) {
        return registered[userAddress];
    }
}

