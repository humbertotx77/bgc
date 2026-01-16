const TronWebModule = require('tronweb');
const TronWeb = TronWebModule.default.TronWeb;

const tronWeb = new TronWeb({
  fullHost: 'https://api.shasta.trongrid.io'
});

const hexAddr = '414c7df258f1af75e732f926be6ad7816ee089c8d8';
const base58Addr = tronWeb.address.fromHex(hexAddr);

console.log(base58Addr);
