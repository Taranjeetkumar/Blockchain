// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @title Fixed DAO using checks-effects-interactions
contract FixedDAO {
    mapping(address => uint256) public balances;
    uint256 public totalBalance;

    function donate() external payable {
        balances[msg.sender] += msg.value;
        totalBalance += msg.value;
    }

    function withdraw() external {
        uint256 bal = balances[msg.sender];
        require(bal > 0, "No balance");

        // state update first (checks-effects-interactions)
        balances[msg.sender] = 0;
        totalBalance -= bal;

        (bool success, ) = msg.sender.call{value: bal}("");
        require(success, "Transfer failed");
    }

    function contractBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
