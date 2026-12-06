PROVENANCE CHAIN - website
==========================
Files:  index.html (landing page)   app.html (the app)   both stay in the same folder.

Open the site
-------------
Option A (no terminal): in VS Code install "Live Server", open this folder,
right click index.html -> "Open with Live Server".

Option B (public link): https://app.netlify.com/drop  -> drag this whole folder onto the page.

For deployment steps, see DEPLOYMENT.txt. Registry.sol and abi.json are included.

First time in the app
---------------------
1. Landing page -> Launch App.
2. The deployed Sepolia Registry address is prefilled. Press Save if needed.
   If an old address appears, replace it with the configured address and press Save.
3. Click "Connect Wallet" and approve the connection in your wallet (network: Sepolia).
   If the wallet is not detected, make sure the page is open from Live Server at http://localhost, not as file://.
4. Register tab: upload an image -> confirm in your wallet.
5. Verify tab checks one image; Batch verify checks a queue of images.

Notes
-----
- The original image shown next to an edited copy is stored in the browser that registered it.
- Everything else is read live from the blockchain. Test network only, no real money.
