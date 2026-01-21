pragma solidity ^0.8.4;

contract CrowdFunding {
    address public owner;
    uint public totalRaised;

    constructor() {
        // Set the contract creator as the owner
        owner = msg.sender;
    }

    function getOwner() public view returns (address) {
        return owner;
    }

    function donate() public payable {
        // Update the total amount raised
        totalRaised += msg.value;
    }

    function getTotalRaised() public view returns (uint) {
        return totalRaised;
    }

    function withdrawFunds() public restricted {
        // Transfer entire contract balance to owner
        payable(owner).transfer(address(this).balance);
    }

    modifier restricted() {
        require(msg.sender == owner, "Only the owner can call this function.");
        _;
    }
}
