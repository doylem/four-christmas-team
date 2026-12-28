# Pickle Bonanza Cake Extravaganza

By The Four Christmas Team.

A 3D multiplayer Christmas game. One HTML file plus a `music` folder, no build step.

Everyone who opens the same web address joins the same game, up to 16 players. Devices connect to each other with WebRTC, and the free PeerJS cloud introduces them.

- Put it online, or push an update: `bash deploy.sh`
- Run it locally: `python3 -m http.server`, then open http://localhost:8000
- Easy numbers to change (lives, speed, jump) are at the top of the script in `index.html`. Search for `const MUSIC` for the volumes, and `const WORLDS` for the worlds: colours, gravity, names, and `ch`, which picks the challenges in each one. `BOSS_HP` is how many cake slices the final boss takes.

Music by matterlive. One track per world plus one for the end screen: search for `const TRACKS` to change which plays where.
