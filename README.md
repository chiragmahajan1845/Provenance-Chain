# Provenance Chain

A browser-based dApp for registering image fingerprints on Ethereum Sepolia and checking whether uploaded images match or resemble registered images.

## What it does

- Connects to MetaMask on Sepolia.
- Registers an image’s SHA-256 fingerprint and perceptual hash on-chain after you approve the wallet transaction.
- Checks SHA-256 for an exact match with a registered image.
- Uses perceptual hash (pHash) to flag visually similar images that may be edited, resized, or compressed copies.
- Includes an optional browser-based AI model that estimates whether an image may be AI-generated.
- Lets you verify one image or a batch and browse blockchain records.

The image itself is not stored on the blockchain. Similarity and AI results are estimates, not proof that an image is authentic, altered, or AI-generated.

## Run locally

1. Serve this folder with VS Code Live Server or another local web server.
2. Open `index.html` at its `http://localhost` address. A browser wallet may not connect when the page is opened as `file://`.
3. Connect MetaMask, select Sepolia, and configure the Registry contract address if needed.
4. To register an image, upload it and approve the transaction in MetaMask. Use Sepolia test ETH only.

The optional AI model loads in the browser and needs an internet connection. Its first load may take a little time. If it cannot load, blockchain and hash-based checks can still run.

## Contract

- `Registry.sol` — Solidity registry contract
- `abi.json` — contract ABI
- `DEPLOYMENT.txt` — deployment and setup instructions

The app expects a Registry contract deployed on Sepolia. Contract addresses are network-specific.
