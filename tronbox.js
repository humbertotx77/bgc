module.exports = {
    networks: {
      shasta: {
        privateKey: '829e6a0105970de328537c51111cd4796969f2120c53d806652cd02236c30d78',
        userFeePercentage: 100,
        feeLimit: 1_000_000_000,
        fullHost: 'https://api.shasta.trongrid.io',
        network_id: '*'
      }
    },
    compilers: {
      solc: {
        version: '0.8.6'
      }
    }
  };
  