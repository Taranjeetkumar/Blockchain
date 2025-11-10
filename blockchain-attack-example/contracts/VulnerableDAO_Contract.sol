// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract VulnerableDAO {
    mapping(address => uint256) public balances;
    uint256 public totalBalance;
    function deposit() public payable {
        balances[msg.sender] += msg.value;
        totalBalance += msg.value;
    }

    function withdraw(uint256 amount) public {
        require(balances[msg.sender] >= amount, "Not enough balance");

        // Sending funds before updating balance
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Transfer failed");

        balances[msg.sender] -= amount;
        totalBalance -= amount;
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}
