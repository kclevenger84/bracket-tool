# Bracket Tool

A free tournament bracket overlay for OBS, made by a school esports coach for school streams.

- **Manual brackets**: 2 to 32 teams, single elimination (with or without a 3rd place match) or double elimination, team logos, up to 12 brackets stored.
- **start.gg / Challonge**: paste the bracket link; names, scores and winners fill in by themselves (no account or API key).
- Controls in their own window (or an OBS dock), your own colors and corner logo, a champion banner, Stream Deck / Companion links.
- Windows, OBS Studio. Runs on your own PC only (127.0.0.1, port 8094).

## Download and run
1. Go to **Releases** (right side of this page) and download **Bracket Tool.zip**. It includes `node.exe`, so there is nothing to install.
2. Right-click the zip → Properties → tick **Unblock** → OK, then Extract All.
3. Double-click **Open Bracket Tool.bat**. If Windows says "Windows protected your PC", click More info → Run anyway.
4. In OBS add a **Browser** source: `http://127.0.0.1:8094/overlay`, width 1920, height 1080.

Everything else is in **README.txt**.

(The green "Code → Download ZIP" button gives the same files without `node.exe`: then install Node.js LTS from nodejs.org first.)

## Licence
Copyright (c) 2026 Kevin Clevenger. [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/): free to use, share and change for your school; keep the credit; not for sale. Node.js and the Rajdhani font keep their own licences: see `Licences/`.
