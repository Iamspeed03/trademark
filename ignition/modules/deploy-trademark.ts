import { ethers } from "hardhat";

async function main() {
  const trademarkNftFactory = await ethers.getContractFactory("TrademarkNFT");
  const trademarkNft = await trademarkNftFactory.deploy();

  await trademarkNft.waitForDeployment();

  console.log(
    `TrademarkNFT contract successfully deployed to: ${trademarkNft.target}`
  );
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});