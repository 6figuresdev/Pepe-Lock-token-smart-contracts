// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract Pepe is ERC20 {

    address public owner;
    address public locktoken;

    constructor(address _locktoken) ERC20("Pepe", "PEPE") {
        owner = msg.sender;
        locktoken = _locktoken;

        _mint(msg.sender, 21000000 * 10 **  decimals());
    }

    function mint() private {
        _mint(owner, 21000000 * 10 **  decimals());
    }
}

contract TokenLock {

    address public tokenAddress;

    constructor(address _tokenAddress) {
        tokenAddress = _tokenAddress;
    }

    function lockTokens(uint256 amount) public {

        IERC20(tokenAddress).transferFrom(
            msg.sender,
            address(this),
            amount
        );
    }

    function unlockTokens(uint256 amount) public {

        IERC20(tokenAddress).transfer(
            msg.sender,
            amount
        );
    }

    function getContractBalance() public view returns(uint256) {

        return IERC20(tokenAddress).balanceOf(address(this));
    }
}