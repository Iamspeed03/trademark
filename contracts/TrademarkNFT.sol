// SPDX-License-Identifier: MIT
pragma solidity ^0.8.9;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/utils/Counters.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract TrademarkNFT is ERC721, Ownable {
    using Counters for Counters.Counter;
    Counters.Counter private _tokenIdCounter;

    struct Trademark {
        string markText;
        string logoHash;
        uint256 registrationDate;
        uint16[] classes;
    }

    mapping(uint256 => Trademark) public trademarkDetails;
    mapping(string => bool) private _markTextExists;

    constructor() ERC721("Decentralized Trademark Ledger", "TNFT") {}

    function registerTrademark(
        string memory _markText,
        string memory _logoHash,
        uint16[] memory _classes
    ) public {
        require(!_markTextExists[_markText], "Trademark text already exists.");
        
        _tokenIdCounter.increment();
        uint256 newTokenId = _tokenIdCounter.current();

        _safeMint(msg.sender, newTokenId);

        trademarkDetails[newTokenId] = Trademark({
            markText: _markText,
            logoHash: _logoHash,
            registrationDate: block.timestamp,
            classes: _classes
        });

        _markTextExists[_markText] = true;
    }

    function getTrademarkDetails(uint256 tokenId) public view returns (Trademark memory) {
        require(_exists(tokenId), "Trademark ID does not exist.");
        return trademarkDetails[tokenId];
    }
}