# Gigamon RPS Battle

## Overview

Gigamon RPS Battle is a decentralized gaming application that combines "alpha/sigma/chad" NFT meme style aesthetics with a Rock Paper Scissors betting system. Players create accounts using username/password combinations that generate deterministic wallets, manage MATIC tokens through a dual-balance system (wallet + game contract), and engage in challenges against other players for cryptocurrency rewards. The application features a smart contract-based challenge system where users can post challenges with specific betting amounts and accept challenges from others. It is fraud proof due to dual hashing through commitment and reveal betting rounds. The entire game can be downloaded and run in a trustless manner by simply running the index.html file. There is no need to connect Metamask which is an advantage for automated game play mechanics. Please notice this is a proof of concept so do not bet large sums as there
would ideally be more redundancy in the design for production. This project is only meant for fun and is not being used for commercial purposes. Therefore, we ask you take note there is no commercial license available for reproduction. What this does show is how seemless completely trustless blockchain games can be. The process of commit and reveal schemes can be sped up further if users sign commitments and update the state of the contract offline.

### Frontend Architecture
- **Single-page vanilla HTML/CSS/JavaScript application** - The entire frontend is contained in a single HTML file with embedded styling and scripting for simplicity and ease of deployment
- **Web3 integration** - Uses Web3.js library
- **Responsive design** - Retro-themed UI with animated gradients and responsive layout using CSS Grid/Flexbox
- **Username/password wallet generation** - Deterministic wallet creation from username and password using SHA-256 hashing with salt

### Solidity Architecture
- **Smart contract-based logic** - Core game mechanics handled by Ethereum/Polygon smart contracts
- **Stateless design** - No traditional backend server; all state managed on-chain
- **Simple trustless contract** - To show the proof of concept, fully decentralized, ownerless

### Blockchain Integration
- **Polygon network** - Connects to the Polygon network (https://polygon-rpc.com) for lower transaction fees
- **Challenge system** - Smart contract manages challenge posting, acceptance, and resolution
- **Dual-balance system** - Players manage MATIC in both wallet and game contract with deposit/withdrawal options
- **Character registration** - Users can register character types each with their own special moves and catch phrases.

### Game Mechanics
- **Challenge-based gameplay** - Players post challenges with specific bet amounts and time limits
- **Commitment-reveal scheme** - Uses cryptographic hashes to prevent cheating in move selection
- **User salt is deterministic** - Uses clever technique to sign generic message and salt it with a nonce
- **Forgotten salts can brute force** - Any lost data can be computed since it is deterministic
- **Rematch functionality** - Built-in rematch system for continuous play
- **Time-limited challenges** - Challenges expire if not accepted within specified timeframe
- **Grief-proof(almost)** - Users who time out on purpose lose if the other revealed. Could add time weighted penalties for late replies.

### Potential
- **NFT integration** - It is possible to add NFTs with special moves and bonuses
- **RPG style map and gameplay** - Can collect Gigamon in large MMORPG style blockchain game with items, stats, levels, etc
- **Different types of P2P games** - Dice combat with feigns, P2P poker, magic the gathering hybrids, p2p combat with special cards, etc
- **Real time P2P gaming** - Can use signatures of state updates to save on gas while enforcing honesty with deposits and arbitration RNG based on HP
- **Hashing for hidden prizes** - Embed puzzles in plain sight to encourage users to explore the map and unlock trustless prizes
- **RNG based on pool of hashes and future block** - In game randoms can be fairly safe when having players combine their hashes with future blocks.
- **AI encounters with story telling and hashing** - Surprising characters through decentralized servers using AI to generate stories and quests.
- **Possibilities are endless** - Allow for adjacent maps with new rules and games letting users transfer characters across contracts on chain.