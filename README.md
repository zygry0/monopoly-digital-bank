# Monopoly Digital Bank

A responsive, zero-build **Monopoly Board Game Digital Banking App** with **strictly per-game isolated database storage**.

## Per-Game-Only Database Design

- **No global accounts or cross-game player profiles.** Every player, balance, property deed, house/hotel count, and transaction exists strictly inside its own game session (`game_id`).
- **Browser Storage (default):** Each game is stored under its own isolated key (`monopoly_bank_game::<gameId>`). Deleting a game immediately purges all player and transaction data for that game.
- **SQL Backend Schema (`schema.sql`):** Ready for PostgreSQL or Supabase if you want cloud multiplayer sync. Uses `ON DELETE CASCADE` on `game_id` so removing a game automatically deletes every associated player, deed, and transaction.

## Features

- Transfer Desk (Bank, Players, optional Free Parking Pot) with quick amount chips and Pass GO / Taxes / Bail presets
- All 28 classic Monopoly properties (22 streets, 4 railroads, 2 utilities) with official buy prices, mortgage values, and rent calculations
- House & Hotel builder (auto-charges Bank on build, refunds 50% on sell)
- Live Net Worth stacked bar chart (Cash vs. Property & Buildings)
- Searchable Transaction Ledger with **Undo Last Transaction**
- JSON Export/Import for individual game snapshots

## Free Deployment (GitHub Pages)

1. Push the contents of this folder to the `main` branch of your GitHub repository.
2. In your repository, go to **Settings → Pages**.
3. Under **Build and deployment → Source**, select **GitHub Actions** (the included `.github/workflows/deploy-pages.yml` deploys automatically).
4. Your app will be live at `https://<your-username>.github.io/<repo-name>/`.

You can also drag-and-drop this folder onto **Netlify Drop** or import the repo into **Vercel** with zero build configuration.
