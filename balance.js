const TronWeb = require('tronweb').default.TronWeb;

const tronWeb = new TronWeb({
  fullHost: 'https://api.shasta.trongrid.io', // testnet Shasta
});

const address = 'TVB94sQYCnz1PEXL8pbiUCshANkG59eJch';

async function getBalance() {
  try {
    const balanceInSun = await tronWeb.trx.getBalance(address);
    const balanceInTRX = balanceInSun / 1_000_000; // 1 TRX = 1,000,000 Sun
    console.log(`Balance de TRX en ${address}: ${balanceInTRX} TRX`);
  } catch (error) {
    console.error('Error obteniendo saldo:', error);
  }
}

getBalance();
