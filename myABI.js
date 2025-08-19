const myContractABI = [
    {
        "inputs": [
            {
                "internalType": "bytes32",
                "name": "challengeId",
                "type": "bytes32"
            }
        ],
        "name": "acceptChallenge",
        "outputs": [],
        "stateMutability": "nonpayable",
        "type": "function"
    },
    {
        "inputs": [
            {
                "internalType": "bytes32",
                "name": "challengeId",
                "type": "bytes32"
            }
        ],
        "name": "checkTimeout",
        "outputs": [],
        "stateMutability": "nonpayable",
        "type": "function"
    },
    {
        "inputs": [],
        "name": "deposit",
        "outputs": [],
        "stateMutability": "payable",
        "type": "function"
    },
    {
        "inputs": [
            {
                "internalType": "address",
                "name": "challengerAddr",
                "type": "address"
            },
            {
                "internalType": "uint256",
                "name": "hostAmount",
                "type": "uint256"
            },
            {
                "internalType": "uint256",
                "name": "challengerAmount",
                "type": "uint256"
            },
            {
                "internalType": "uint256",
                "name": "offerExpiration",
                "type": "uint256"
            },
            {
                "internalType": "uint256",
                "name": "timeLimit",
                "type": "uint256"
            }
        ],
        "name": "postChallenge",
        "outputs": [],
        "stateMutability": "nonpayable",
        "type": "function"
    },
    {
        "inputs": [
            {
                "internalType": "bytes32",
                "name": "challengeId",
                "type": "bytes32"
            }
        ],
        "name": "proposeRematch",
        "outputs": [],
        "stateMutability": "nonpayable",
        "type": "function"
    },
    {
        "inputs": [
            {
                "internalType": "uint256",
                "name": "chartype",
                "type": "uint256"
            }
        ],
        "name": "registerCharacter",
        "outputs": [],
        "stateMutability": "nonpayable",
        "type": "function"
    },
    {
        "inputs": [
            {
                "internalType": "bytes32",
                "name": "challengeId",
                "type": "bytes32"
            }
        ],
        "name": "removeExpiredOffer",
        "outputs": [],
        "stateMutability": "nonpayable",
        "type": "function"
    },
    {
        "inputs": [
            {
                "internalType": "bytes32",
                "name": "challengeId",
                "type": "bytes32"
            },
            {
                "internalType": "uint8",
                "name": "move",
                "type": "uint8"
            },
            {
                "internalType": "string",
                "name": "salt",
                "type": "string"
            }
        ],
        "name": "revealMove",
        "outputs": [],
        "stateMutability": "nonpayable",
        "type": "function"
    },
    {
        "inputs": [
            {
                "internalType": "bytes32",
                "name": "challengeId",
                "type": "bytes32"
            },
            {
                "internalType": "bytes32",
                "name": "moveHash",
                "type": "bytes32"
            }
        ],
        "name": "submitHash",
        "outputs": [],
        "stateMutability": "nonpayable",
        "type": "function"
    },
    {
        "inputs": [
            {
                "internalType": "uint256",
                "name": "amount",
                "type": "uint256"
            }
        ],
        "name": "withdraw",
        "outputs": [],
        "stateMutability": "nonpayable",
        "type": "function"
    },
    {
        "inputs": [
            {
                "internalType": "address",
                "name": "",
                "type": "address"
            }
        ],
        "name": "balances",
        "outputs": [
            {
                "internalType": "uint256",
                "name": "",
                "type": "uint256"
            }
        ],
        "stateMutability": "view",
        "type": "function"
    },
    {
        "inputs": [
            {
                "internalType": "bytes32",
                "name": "",
                "type": "bytes32"
            }
        ],
        "name": "challengeIndex",
        "outputs": [
            {
                "internalType": "uint256",
                "name": "",
                "type": "uint256"
            }
        ],
        "stateMutability": "view",
        "type": "function"
    },
    {
        "inputs": [
            {
                "internalType": "uint256",
                "name": "",
                "type": "uint256"
            }
        ],
        "name": "challengeList",
        "outputs": [
            {
                "internalType": "bytes32",
                "name": "",
                "type": "bytes32"
            }
        ],
        "stateMutability": "view",
        "type": "function"
    },
    {
        "inputs": [
            {
                "internalType": "bytes32",
                "name": "",
                "type": "bytes32"
            }
        ],
        "name": "challenges",
        "outputs": [
            {
                "internalType": "address",
                "name": "host",
                "type": "address"
            },
            {
                "internalType": "address",
                "name": "challenger",
                "type": "address"
            },
            {
                "internalType": "uint256",
                "name": "hostAmount",
                "type": "uint256"
            },
            {
                "internalType": "uint256",
                "name": "challengerAmount",
                "type": "uint256"
            },
            {
                "internalType": "uint256",
                "name": "startTime",
                "type": "uint256"
            },
            {
                "internalType": "uint256",
                "name": "timeLimit",
                "type": "uint256"
            },
            {
                "internalType": "bytes32",
                "name": "hostHash",
                "type": "bytes32"
            },
            {
                "internalType": "bytes32",
                "name": "challengerHash",
                "type": "bytes32"
            },
            {
                "internalType": "uint8",
                "name": "hostReveal",
                "type": "uint8"
            },
            {
                "internalType": "uint8",
                "name": "challengerReveal",
                "type": "uint8"
            },
            {
                "internalType": "uint8",
                "name": "rematchFlag",
                "type": "uint8"
            },
            {
                "internalType": "bool",
                "name": "resolved",
                "type": "bool"
            },
            {
                "internalType": "uint256",
                "name": "offerExpiration",
                "type": "uint256"
            }
        ],
        "stateMutability": "view",
        "type": "function"
    },
    {
        "inputs": [
            {
                "internalType": "address",
                "name": "",
                "type": "address"
            }
        ],
        "name": "characterType",
        "outputs": [
            {
                "internalType": "uint256",
                "name": "",
                "type": "uint256"
            }
        ],
        "stateMutability": "view",
        "type": "function"
    },
    {
        "inputs": [
            {
                "internalType": "address",
                "name": "",
                "type": "address"
            },
            {
                "internalType": "uint256",
                "name": "",
                "type": "uint256"
            }
        ],
        "name": "userChallenges",
        "outputs": [
            {
                "internalType": "bytes32",
                "name": "",
                "type": "bytes32"
            }
        ],
        "stateMutability": "view",
        "type": "function"
    }
]