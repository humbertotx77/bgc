const BGCCoin = artifacts.require("BGCCoin");

module.exports = function (deployer) {
  // Pasa el valor inicial que quieres para totalSupply
  const initialSupply = 1000000; // 1,000,000 tokens

  deployer.deploy(BGCCoin, initialSupply);
};
