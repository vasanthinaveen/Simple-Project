// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Inventory {
    address public owner;

    struct Item {
        string name;
        uint256 quantity;
    }

    mapping(uint256 => Item) public items;
    uint256 public itemCount;

    modifier onlyOwner() {
        _onlyOwner();
        _;
    }
    function _onlyOwner() internal view{
        require(msg.sender == owner, "Not owner");
    }

    constructor() {
        owner = msg.sender;
    }

    function addItem(string memory name, uint256 quantity) public onlyOwner {
        itemCount++;
        items[itemCount] = Item(name, quantity);
    }

    function getItem(uint256 id) public view returns (string memory, uint256) {
        Item memory item = items[id];
        return (item.name, item.quantity);
    }
}
