// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RpsContract {
    struct Challenge {
        address host;
        address challenger;
        uint256 hostAmount;
        uint256 challengerAmount;
        uint256 startTime;
        uint256 timeLimit;
        bytes32 hostHash;
        bytes32 challengerHash;
        uint8 hostReveal;
        uint8 challengerReveal;
        uint8 rematchFlag; // 0 = no rematch, 1 = host ready, 2 = challenger ready, 3 = both
        bool resolved;
        uint256 offerExpiration; // duration in seconds
    }

    mapping(bytes32 => Challenge) public challenges;
    mapping(address => uint256) public balances;
    mapping(address => bytes32[]) public userChallenges;
    mapping(address => uint256) public characterType;
    mapping(address => uint256) public nonce;

    bytes32[] public challengeList;
    mapping(bytes32 => uint256) public challengeIndex;

    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }

    function withdraw(uint256 amount) external {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);
    }

    function registerCharacter(uint256 chartype) external {
        characterType[msg.sender] = chartype;
    }

    function generateChallengeId(uint256 index) internal view returns (bytes32) {
        return keccak256(abi.encodePacked(msg.sender, index, block.timestamp));
    }

    function postChallenge(address challengerAddr, uint256 hostAmount, uint256 challengerAmount, uint256 offerExpiration, uint256 timeLimit) external {
        require(offerExpiration >= 10 minutes && offerExpiration <= 30 days, "Expiration must be 10m to 30d");
        require(timeLimit >= 10 minutes && timeLimit <= 1 hours, "Time limit must be 10m to 1h");
        require(balances[msg.sender] >= hostAmount, "Insufficient balance");
        balances[msg.sender] -= hostAmount;
        bytes32 challengeId = generateChallengeId(nonce[msg.sender]);
        nonce[msg.sender] += 1;
        challenges[challengeId] = Challenge({
            host: msg.sender,
            challenger: challengerAddr,
            hostAmount: hostAmount,
            challengerAmount: challengerAmount,
            startTime: 0,
            timeLimit: timeLimit,
            hostHash: 0,
            challengerHash: 0,
            hostReveal: 0,
            challengerReveal: 0,
            rematchFlag: 0,
            resolved: false,
            offerExpiration: block.timestamp + offerExpiration
        });

        userChallenges[msg.sender].push(challengeId);
        if (challengerAddr != address(0)) {
            userChallenges[challengerAddr].push(challengeId);
        } else {
            if(challengeList.length == 0) {
                challengeList.push(keccak256(abi.encodePacked(block.timestamp)));
            }
            challengeList.push(challengeId);
            challengeIndex[challengeId] = challengeList.length - 1;
        }
    }

    function acceptChallenge(bytes32 challengeId) external {
        Challenge storage ch = challenges[challengeId];
        require(ch.challenger == address(0) || ch.challenger == msg.sender, "Not authorized");
        require(ch.host != msg.sender, "Can't accept your own challenge");
        require(balances[msg.sender] >= ch.challengerAmount, "Insufficient balance");
        require(ch.startTime == 0, "Already started");
        require(block.timestamp <= ch.offerExpiration, "Offer Expired");
        if(ch.challenger == address(0)) {            
            uint256 idx = challengeIndex[challengeId];
            require(idx != 0);
            bytes32 last = challengeList[challengeList.length - 1];
            challengeList[idx] = last;
            challengeList.pop();
            delete challengeIndex[challengeId];
            userChallenges[msg.sender].push(challengeId);
        }        
        balances[msg.sender] -= ch.challengerAmount;
        ch.challenger = msg.sender;
        ch.startTime = block.timestamp;
    }

    function removeExpiredOffer(bytes32 challengeId) external {
        Challenge storage ch = challenges[challengeId];
        require(ch.challenger == address(0), "Challenge already accepted");
        require(block.timestamp > ch.offerExpiration, "Not yet expired");

        balances[ch.host] += ch.hostAmount;
        delete challenges[challengeId];

        uint256 idx = challengeIndex[challengeId];
        require(idx != 0, "Invalid index");
        bytes32 last = challengeList[challengeList.length - 1];
        challengeList[idx] = last;
        challengeIndex[last] = idx;
        challengeList.pop();
        delete challengeIndex[challengeId];
    }

    function submitHash(bytes32 challengeId, bytes32 moveHash) external {
        Challenge storage ch = challenges[challengeId];
        require(msg.sender == ch.host || msg.sender == ch.challenger, "Not a participant");

        if (msg.sender == ch.host) {
            require(ch.hostHash == 0, "Hash already posted");
            ch.hostHash = moveHash;
        } else {
            require(ch.challengerHash == 0, "Hash already posted");
            ch.challengerHash = moveHash;
        }
        ch.startTime = block.timestamp;
    }

    function revealMove(bytes32 challengeId, uint8 move, string memory salt) external {
        Challenge storage ch = challenges[challengeId];
        require(block.timestamp <= ch.startTime + ch.timeLimit, "Time expired");
        require(ch.hostHash != 0 && ch.challengerHash != 0, "Both hashes must be registered first.");
        require(move >= 1 && move <= 3, "Invalid move");

        bytes32 hash = keccak256(abi.encodePacked(move, salt));

        if (msg.sender == ch.host) {
            require(ch.hostHash == hash, "Invalid hash");
            require(ch.hostReveal == 0, "Already revealed");
            ch.hostReveal = move;
        } else if (msg.sender == ch.challenger) {
            require(ch.challengerHash == hash, "Invalid hash");
            require(ch.challengerReveal == 0, "Already revealed");
            ch.challengerReveal = move;
        }
        ch.startTime = block.timestamp;
        if (ch.hostReveal != 0 && ch.challengerReveal != 0) {
            resolveChallenge(challengeId);
        }
    }

    function resolveChallenge(bytes32 challengeId) internal {
        Challenge storage ch = challenges[challengeId];
        require(!ch.resolved, "Already resolved");
        ch.resolved = true;

        uint8 h = ch.hostReveal;
        uint8 c = ch.challengerReveal;
        address winner;

        if (h == c) {
            balances[ch.host] += ch.hostAmount;
            balances[ch.challenger] += ch.challengerAmount;
        } else if ((h == 1 && c == 3) || (h == 2 && c == 1) || (h == 3 && c == 2)) {
            winner = ch.host;
            balances[winner] += ch.hostAmount + ch.challengerAmount;
        } else {
            winner = ch.challenger;
            balances[winner] += ch.hostAmount + ch.challengerAmount;
        }
    }

    function checkTimeout(bytes32 challengeId) external {
        Challenge storage ch = challenges[challengeId];
        require(!ch.resolved, "Already resolved");
        require(ch.startTime != 0 && block.timestamp > ch.startTime + ch.timeLimit, "Still active");
        ch.resolved = true;
        if(ch.hostHash == 0 || ch.challengerHash == 0) {
            if (ch.hostHash == 0 && ch.challengerHash != 0) {
                balances[ch.challenger] += ch.hostAmount + ch.challengerAmount;
            } else if (ch.challengerHash == 0 && ch.hostHash != 0) {
                balances[ch.host] += ch.hostAmount + ch.challengerAmount;
            } else {
                balances[ch.host] += ch.hostAmount;
                balances[ch.challenger] += ch.challengerAmount;
            }
            return;
        }
        if (ch.hostReveal == 0 && ch.challengerReveal != 0) {
            balances[ch.challenger] += ch.hostAmount + ch.challengerAmount;
        } else if (ch.challengerReveal == 0 && ch.hostReveal != 0) {
            balances[ch.host] += ch.hostAmount + ch.challengerAmount;
        } else {
            balances[ch.host] += ch.hostAmount;
            balances[ch.challenger] += ch.challengerAmount;
        }
    }

    function proposeRematch(bytes32 challengeId) external {
        Challenge storage ch = challenges[challengeId];
        require(ch.resolved, "Challenge not yet resolved");
        require(block.timestamp <= ch.startTime + ch.timeLimit, "Time expired");

        if (msg.sender == ch.host && (ch.rematchFlag == 0 || ch.rematchFlag == 2)) {
            ch.rematchFlag += 1;
        } else if (msg.sender == ch.challenger && (ch.rematchFlag == 0 || ch.rematchFlag == 1)) {
            ch.rematchFlag += 2;
        }

        if (ch.rematchFlag == 3) {
            // Reset for rematch
            ch.startTime = block.timestamp;
            ch.hostHash = 0;
            ch.challengerHash = 0;
            ch.hostReveal = 0;
            ch.challengerReveal = 0;
            ch.rematchFlag = 0;
            ch.resolved = false;
        }
    }
}