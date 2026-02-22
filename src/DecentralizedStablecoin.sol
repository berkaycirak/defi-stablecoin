// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
import { ERC20 } from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import { ERC20Burnable } from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import { Ownable } from "@openzeppelin/contracts/access/Ownable.sol";

// This is considered an Exogenous, Decentralized, Anchored (pegged), Crypto Collateralized low volitility coin

/// @title Decentralized Stablecoin (DSC)
/// @author Berkay
/// @notice This contract implements a decentralized, exogenous crypto-collateralized stablecoin mechanism.
/// @dev The contract is intended to be pegged to $1.00 and collateralized by crypto assets such as wETH and wBTC.
contract DecentralizedStablecoin is ERC20Burnable, Ownable {
    error DecentralizedStablecoin__MustBeMoreThanZero();
    error DecentralizedStablecoin__BurnAmountExceedsBalance();
    error DecentralizedStablecoin__ZeroAddress();

    constructor(address _logic) ERC20("DecentralizedStablecoin", "DSC") Ownable(_logic) {}

    function burn(uint256 _amount) public override onlyOwner {
        uint256 balance = balanceOf(msg.sender);
        if (_amount <= 0) {
            revert DecentralizedStablecoin__MustBeMoreThanZero();
        }

        if (balance < _amount) {
            revert DecentralizedStablecoin__BurnAmountExceedsBalance();
        }

        super.burn(_amount);
    }

    function mint(address _to, uint256 _amount) external onlyOwner returns (bool) {
        if (_to == address(0)) revert DecentralizedStablecoin__ZeroAddress();
        if (_amount <= 0) revert DecentralizedStablecoin__MustBeMoreThanZero();

        _mint(_to, _amount); //coming from ERC20Burnable's inherited ERC20
        return true;
    }
}
