const TronWeb = require('tronweb');
const fs = require('fs');

// Configura tu nodo Shasta y wallet aquí
const fullNode = 'https://api.shasta.trongrid.io';
const solidityNode = 'https://api.shasta.trongrid.io';
const eventServer = 'https://api.shasta.trongrid.io';
const walletAddress = 'TVB94sQYCnz1PEXL8pbiUCshANkG59eJch'; // Tu wallet

// Carga JSON compilado del contrato
const contractJSON = JSON.parse(fs.readFileSync('./build/contracts/BGC.json', 'utf8'));
const contractAddress = contractJSON.networks['*']?.address || contractJSON.networks['shasta']?.address;

const tronWeb = new TronWeb(fullNode, solidityNode, eventServer);

async function main() {
  try {
    const contract = await tronWeb.contract(contractJSON.abi, contractAddress);

    const owner = await contract.owner().call();

    const balanceTRXSun = await tronWeb.trx.getBalance(walletAddress);
    const balanceTRX = balanceTRXSun / 1_000_000;

    const balanceToken = await contract.balanceOf(walletAddress).call();
    const decimals = 6;
    const balanceTokenAdjusted = balanceToken / (10 ** decimals);

    console.log('--- INFORMACIÓN DE WALLET Y TOKEN BGC ---');
    console.log('Wallet address:', walletAddress);
    console.log('Contrato token BGC:', contractAddress);
    console.log('Owner del contrato:', owner);
    console.log('Saldo TRX en wallet:', balanceTRX, 'TRX');
    console.log(`Saldo Token BGC en wallet: ${balanceTokenAdjusted} BGC`);
  } catch (error) {
    console.error('Error al obtener la información:', error);
  }
}

main();
