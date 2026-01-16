// SPDX-License-Identifier: MIT
pragma solidity ^0.8.6;

contract BGCCoin {
    string public name = "BGC Coin";
    string public symbol = "BGC";
    uint8 public constant decimals = 2;  // 0.01 USD por token
    uint256 public totalSupply;

    uint256 private constant DECIMALS_FACTOR = 10 ** uint256(decimals);

    mapping(address => uint256) balances;
    mapping(address => mapping(address => uint256)) allowed;

    address public owner;

    uint256 public startTime;
    uint256 public expirationTime;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    event InitialSupplySet(uint256 supply);

    constructor(uint256 _initialSupply) {
        emit InitialSupplySet(_initialSupply);
        owner = msg.sender;
        totalSupply = _initialSupply * DECIMALS_FACTOR;
        balances[owner] = totalSupply;
        startTime = block.timestamp;
        expirationTime = startTime + (180 days);
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Solo el owner puede ejecutar esta funcion");
        _;
    }

    modifier onlyWhileActive() {
        require(block.timestamp <= expirationTime, "Contrato expirado");
        _;
    }

    // Extender vigencia en días
    function extendExpiration(uint256 additionalDays) public onlyOwner {
        expirationTime += additionalDays * 1 days;
    }

    function balanceOf(address _owner) public view returns (uint256) {
        return balances[_owner];
    }

    function transfer(address _to, uint256 _value) public onlyWhileActive returns (bool) {
        require(_to != address(0), "Direccion invalida");
        require(balances[msg.sender] >= _value, "Saldo insuficiente");

        balances[msg.sender] -= _value;
        balances[_to] += _value;

        emit Transfer(msg.sender, _to, _value);

        return true;
    }

    function approve(address _spender, uint256 _value) public onlyWhileActive returns (bool) {
        require(_value == 0 || allowed[msg.sender][_spender] == 0, "Primero poner a 0 la aprobacion");
        allowed[msg.sender][_spender] = _value;
        emit Approval(msg.sender, _spender, _value);
        return true;
    }

    function increaseAllowance(address _spender, uint256 _addedValue) public returns (bool) {
        allowed[msg.sender][_spender] += _addedValue;
        emit Approval(msg.sender, _spender, allowed[msg.sender][_spender]);
        return true;
    }

    function decreaseAllowance(address _spender, uint256 _subtractedValue) public returns (bool) {
        uint256 oldValue = allowed[msg.sender][_spender];
        if (_subtractedValue > oldValue) {
            allowed[msg.sender][_spender] = 0;
        } else {
            allowed[msg.sender][_spender] = oldValue - _subtractedValue;
        }
        emit Approval(msg.sender, _spender, allowed[msg.sender][_spender]);
        return true;
    }

    function transferFrom(address _from, address _to, uint256 _value) public onlyWhileActive returns (bool) {
        require(_to != address(0), "Direccion invalida");
        require(balances[_from] >= _value, "Saldo insuficiente");
        require(allowed[_from][msg.sender] >= _value, "No autorizado");

        balances[_from] -= _value;
        allowed[_from][msg.sender] -= _value;
        balances[_to] += _value;

        emit Transfer(_from, _to, _value);

        return true;
    }

    function allowance(address _owner, address _spender) public view returns (uint256) {
        return allowed[_owner][_spender];
    }

    function mint(address _to, uint256 _amount) public onlyOwner onlyWhileActive {
        require(_to != address(0), "Direccion invalida");

        uint256 amountWithDecimals = _amount * DECIMALS_FACTOR;
        totalSupply += amountWithDecimals;
        balances[_to] += amountWithDecimals;

        emit Transfer(address(0), _to, amountWithDecimals);
    }

    function burn(uint256 _amount) public onlyWhileActive {
        uint256 amountWithDecimals = _amount * DECIMALS_FACTOR;
        require(balances[msg.sender] >= amountWithDecimals, "Saldo insuficiente");

        balances[msg.sender] -= amountWithDecimals;
        totalSupply -= amountWithDecimals;

        emit Transfer(msg.sender, address(0), amountWithDecimals);
    }

    // El owner puede quemar tokens restantes después de la expiración
    function burnExpiredTokens() public onlyOwner {
        require(block.timestamp > expirationTime, "Contrato no expirado");
        uint256 remaining = balances[owner];
        require(remaining > 0, "No hay tokens para quemar");

        balances[owner] = 0;
        totalSupply -= remaining;

        emit Transfer(owner, address(0), remaining);
    }
}
