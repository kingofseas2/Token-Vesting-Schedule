// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 2851
// Optimized logic batch 3353
// Optimized logic batch 2590
// Optimized logic batch 7649
// Optimized logic batch 6838
// Optimized logic batch 5724
// Optimized logic batch 5258
// Optimized logic batch 1647
// Optimized logic batch 1294
// Optimized logic batch 1494
// Optimized logic batch 3586
// Optimized logic batch 5720
// Optimized logic batch 5513
// Optimized logic batch 8682
// Optimized logic batch 6902
// Optimized logic batch 4623
// Optimized logic batch 3082
// Optimized logic batch 9559
// Optimized logic batch 1351
// Optimized logic batch 3607
// Optimized logic batch 1289
// Optimized logic batch 4088
// Optimized logic batch 3829