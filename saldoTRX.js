const { TronWeb } = require('tronweb');

const tronWeb = new TronWeb({
  fullHost: 'https://api.shasta.trongrid.io',
});


// Dirección de tu wallet en Shasta
const address = 'TVB94sQYCnz1PEXL8pbiUCshANkG59eJch';  // Cambia por tu dirección

async function checkBalance() {
  try {
    const balanceSun = await tronWeb.trx.getBalance(address); // balance en SUN (1 TRX = 1,000,000 SUN)
    const balanceTRX = balanceSun / 1_000_000;
    console.log(`Balance de TRX en ${address}: ${balanceTRX} TRX`);
  } catch (error) {
    console.error('Error al consultar balance:', error);
  }
}

// Ejecuta la consulta cada 30 segundos
setInterval(checkBalance, 30000);

// Ejecuta inmediatamente al iniciar
checkBalance();
