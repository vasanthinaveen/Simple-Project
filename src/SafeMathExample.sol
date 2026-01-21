pragma solidity ^0.8.4;

//import "@openzeppelin/contracts/utils/math/SafeMath.sol";

contract SafeMathExample {
    //using SafeMath for uint256;

    address public owner;
    uint256 public value;

    constructor() {
        owner = msg.sender;
    }

    // Modifier: only owner can modify value
    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    function add(uint256 x, uint256 y) public onlyOwner {
        value = x+y;
    }

    function sub(uint256 x, uint256 y) public onlyOwner {
        value = x-y;
    }

    function mul(uint256 x, uint256 y) public onlyOwner {
        value = x * y;
    }

    function div(uint256 x, uint256 y) public onlyOwner {
        value = x / y;
    }

    function get() public view returns (uint256) {
        return value;
    }
}
