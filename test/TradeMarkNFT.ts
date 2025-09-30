import { expect } from "chai";
import { ethers } from "hardhat";

describe("TrademarkNFT", function () {
  it("Should allow a user to register a trademark and assign ownership", async function () {
    const [owner] = await ethers.getSigners();

    const trademarkNftFactory = await ethers.getContractFactory("TrademarkNFT");
    const trademarkNft = await trademarkNftFactory.deploy();
    await trademarkNft.waitForDeployment();

    const markText = "MyCoolBrand";
    const logoHash = "ipfs://Qm...";
    const classes = [9, 25];

    await trademarkNft.registerTrademark(markText, logoHash, classes);

    const newOwner = await trademarkNft.ownerOf(1);
    expect(newOwner).to.equal(owner.address);

    const details = await trademarkNft.getTrademarkDetails(1);
    expect(details.markText).to.equal(markText);
  });
});