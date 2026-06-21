# DiscordLyrics

Sets your Discord custom status to synced Spotify lyrics in real-time with optional Rich Presence card.

![DiscordLyrics](https://img.shields.io/badge/Plugin-SpotifyLyricsStatus-blue)
![Version](https://img.shields.io/badge/version-1.5.0-green)
![License](https://img.shields.io/badge/license-GPL--3.0--or--later-purple)

## Features

- **Synced Lyrics** — Real-time lyrics displayed in your Discord custom status, synchronized with Spotify playback
- **Rich Presence** — Optional song card with album art, artist, and progress bar
- **22 Font Styles** — Fullwidth, bold, italic, fraktur, small caps, and more Unicode text styles
- **Custom Emoji** — Set a different emoji for each status state (playing, paused, loading, no lyrics)
- **Auto-Update** — Checks GitHub for new versions on startup
- **Windows Native Spotify** — Reads Spotify state directly via Windows GSMTC API
- **Resync Button** — Force re-fetch lyrics for the current song

## Installation

### Automatic (Windows) — Recommended

1. Download [`install.bat`](install.bat) from this repository
2. Double-click to run
3. Follow the on-screen prompts
4. Discord will restart with the plugin installed

> Requires [Git](https://git-scm.com/downloads) and [Node.js](https://nodejs.org/) (v18+) installed.

### Manual

1. Clone Vencord (if you don't already have it):
   ```bash
   git clone https://github.com/Vendicated/Vencord.git
   cd Vencord
   pnpm install
   ```

2. Clone this plugin into `src/userplugins/`:
   ```bash
   cd src/userplugins
   git clone https://github.com/luoxthedev/discordlyrics-vencord.git spotifyLyricsStatus
   ```

3. Build and inject:
   ```bash
   cd ../..
   pnpm build
   pnpm inject
   ```

### Manual (Copy Files)

1. Download `index.ts` and `native.ts` from this repository
2. Create a folder `spotifyLyricsStatus` inside your Vencord `src/userplugins/` directory
3. Paste both files into that folder
4. Rebuild Vencord: `pnpm build && pnpm inject`

## Prerequisites

- [Vencord](https://vencord.dev) installed and injected into Discord
- [Discord Desktop](https://discord.com/download)
- [Spotify](https://spotify.com) (Desktop app on Windows, or Web Player)

## Settings

| Setting | Description |
|---------|-------------|
| **Font Style** | 22 Unicode text styles for your status (normal, fullwidth, bold, fraktur, etc.) |
| **Waiting Dots** | Show animated dots during intro/gaps between lyrics |
| **Loading Text** | Text shown while fetching lyrics (default: "loading lyrics...") |
| **No Lyrics Text** | Text shown when no synced lyrics are found (default: "no synced lyrics") |
| **Paused Prefix** | Text before the song title when paused (default: "Pause - ") |
| **Plain Lyrics Fallback** | Use unsynced lyrics if synced lyrics are unavailable |
| **Rich Presence** | Show a song card with album art and progress |
| **RPC Name** | Name shown on the Rich Presence card (default: "Spotify") |
| **RPC Show When Paused** | Keep the Rich Presence card visible while paused |
| **RPC Show Album Art** | Display album cover on the Rich Presence card |
| **Playing Emoji** | Emoji shown while song plays (unicode only) |
| **Paused Emoji** | Emoji shown while paused (unicode only) |
| **Loading Emoji** | Emoji shown while loading lyrics (unicode only) |
| **No Lyrics Emoji** | Emoji shown when no lyrics found (unicode only) |
| **Resync Lyrics** | Force re-fetch lyrics for the current track |
| **Reset Defaults** | Reset all settings to default values |

> **Note:** Only unicode emojis work in the custom status. Discord custom emojis (Nitro/guild) are not supported in status text.

## How It Works

1. Listens to Spotify player state via FluxDispatcher events and direct API polling
2. Fetches synced lyrics from [LRCLIB](https://lrclib.net) (free, open-source lyrics database)
3. Parses LRC format timestamps and uses binary search to find the current line
4. Dispatches the lyrics as a Discord custom status in real-time
5. Optionally dispatches a Rich Presence activity for the current song

## Contributing

1. Fork this repository
2. Create a feature branch
3. Make your changes
4. Test with your local Vencord installation
5. Submit a pull request

## License

[GPL-3.0-or-later](LICENSE) — Same license as Vencord.

## Credits

- [Vencord](https://github.com/Vendicated/Vencord) — The Discord client mod this plugin is built for
- [LRCLIB](https://lrclib.net) — Free synced lyrics API
- Built with help from [Claude Code](https://claude.ai/code)
