# ♟ Arc Chess — Onchain Chess with USDC Wagers

Chess game di Arc Testnet. Bayar USDC untuk bermain, menang dan dapat USDC.

## Stack
- **Smart Contract**: Solidity 0.8.30 + Foundry
- **Frontend**: Next.js 14 + TypeScript + Tailwind
- **Blockchain**: Arc Testnet (Circle's L1, Chain ID: 5042002)
- **Token**: USDC native (gas + payment)
- **Chess AI**: Minimax + Alpha-Beta Pruning (depth 3)

---

## 🚀 Step-by-Step Deployment

### 1. Install Tools

```bash
# Install Node.js (https://nodejs.org) lalu:
npm install

# Install Foundry (untuk deploy smart contract)
curl -L https://foundry.paradigm.xyz | bash
foundryup
```

### 2. Setup Wallet

```bash
# Generate wallet baru
cast wallet new
# Simpan Address dan Private Key nya!
```

### 3. Dapat Testnet USDC

1. Buka https://faucet.circle.com
2. Pilih **Arc Testnet**
3. Paste wallet address kamu
4. Klik Request → dapat 1 USDC/hari

### 4. Setup Environment

```bash
cp .env.example .env
# Edit .env dan isi PRIVATE_KEY dengan private key wallet kamu
```

### 5. Deploy Smart Contract

```bash
bash deploy.sh
```

Output akan seperti ini:
```
Deployer: 0xB815A0c4bC23930119324d4359dB65e27A846A2d
Deployed to: 0x32368037b14819C9e5Dbe96b3d67C59b8c65c4BF
Transaction hash: 0xeba0fc...
```

Copy alamat `Deployed to:` lalu tambahkan ke `.env`:
```
NEXT_PUBLIC_CONTRACT_ADDRESS=0x32368037b14819C9e5Dbe96b3d67C59b8c65c4BF
```

Verifikasi di: https://testnet.arcscan.app

### 6. Jalankan Lokal

```bash
cp .env .env.local
npm run dev
```

Buka http://localhost:3000

### 7. Deploy ke Vercel

```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
vercel

# Set environment variables di Vercel dashboard:
# NEXT_PUBLIC_CONTRACT_ADDRESS = alamat contract kamu
# NEXT_PUBLIC_USDC_ADDRESS     = 0x1c7D4B196Cb0C7B01d743Fbc6116a902379C7238
```

Atau push ke GitHub → connect repo ke Vercel → auto deploy!

---

## 📱 Cara Main

1. **Install MetaMask** → https://metamask.io
2. **Connect wallet** → klik "Connect Wallet" di app
3. **Switch ke Arc Testnet** → klik tombol "Switch to Arc Testnet" (otomatis tambah network)
4. **Dapat USDC** → https://faucet.circle.com
5. **Pilih mode game**:
   - **PvP (1 USDC)**: Buat game, tunggu lawan join, main, menang = 1.9 USDC
   - **vs AI (0.5 USDC)**: Langsung main lawan bot

---

## 🔧 Arc Testnet Network Details

| Parameter | Value |
|-----------|-------|
| Chain ID  | 5042002 |
| RPC URL   | https://rpc.testnet.arc.network |
| Explorer  | https://testnet.arcscan.app |
| Faucet    | https://faucet.circle.com |
| Gas Token | USDC |

---

## 📄 Smart Contract (ChessGame.sol)

### Fungsi utama:
- `createPvPGame()` — Buat game PvP (lock 1 USDC)
- `joinPvPGame(gameId)` — Join game sebagai black (lock 1 USDC)
- `createAIGame()` — Buat game vs AI (lock 0.5 USDC)
- `settleGame(gameId, winner)` — Settle hasil (only owner)
- `claimWinnings()` — Claim kemenangan USDC

### Fee Structure:
- Platform fee: 5%
- PvP winner gets: 1.9 USDC dari pot 2 USDC
- AI win gets: ~0.475 USDC dari 0.5 USDC

### Settlement:
Saat ini hasil game di-settle oleh owner wallet (kamu sebagai deployer).
Di production, ini bisa di-replace dengan:
- Chainlink oracle
- ZK proof verifikasi game
- Multi-sig DAO governance

Untuk settle manual:
```bash
# 1 = WHITE wins, 2 = BLACK wins, 3 = DRAW
cast send $CONTRACT_ADDRESS "settleGame(uint256,uint8)" 0 1 \
  --rpc-url $ARC_TESTNET_RPC_URL \
  --private-key $PRIVATE_KEY
```

---

## 🏗 Project Structure

```
chess-arc/
├── contracts/
│   └── ChessGame.sol       ← Smart contract
├── src/
│   ├── app/
│   │   ├── page.tsx         ← Root page
│   │   ├── layout.tsx       ← App layout
│   │   └── globals.css      ← Global styles
│   ├── components/
│   │   ├── WalletBar.tsx    ← Wallet connect UI
│   │   ├── Lobby.tsx        ← Game lobby
│   │   └── ChessBoard.tsx   ← Chess game
│   ├── hooks/
│   │   └── useWeb3.ts       ← Web3 + contract hooks
│   └── lib/
│       ├── chessAI.ts       ← Minimax AI engine
│       └── constants.ts     ← Game constants
├── deploy.sh                ← Deployment script
├── foundry.toml             ← Foundry config
├── vercel.json              ← Vercel config
└── README.md
```

---

## ⚠️ Catatan Penting

- Ini adalah **testnet** — USDC tidak punya nilai nyata
- Jangan pernah commit `.env` ke GitHub (sudah ada di .gitignore)
- Simpan private key dengan aman
- Smart contract belum diaudit — jangan deploy ke mainnet tanpa audit
