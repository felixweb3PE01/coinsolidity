// SPDX-License-Identifier: MIT
pragma solidity ^0.8.31;

error Unauthorizedaccess();
contract Coin{
    address minter;
    uint256 balance;
    mapping (address => uint256) note;

    event info(address sender, address reciever, uint256 amountSent);

    constructor(){
        minter = msg.sender;
    }

    function mint()public view{
        if(minter!=msg.sender){
            revert Unauthorizedaccess();
        }

    }
    function send(address _reciever, uint256 amount)public{

        emit info(msg.sender, _reciever, amount);
    }
}
//80655