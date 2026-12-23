# The Four Christmas Team

A 3D multiplayer Christmas game. One HTML file plus one music file, no build step.

Everyone who opens the same web address joins the same game, up to 16 players. Devices connect to each other with WebRTC, and the free PeerJS cloud introduces them.

- Put it online, or push an update: `bash deploy.sh`
- Run it locally: `python3 -m http.server`, then open http://localhost:8000
- Easy numbers to change (lives, speed, jump) are at the top of the script in `index.html`. Search for `const MUSIC` for the volumes, and `const WORLDS` for the five worlds: colours, gravity and names.

Music: The Great Filter by matterlive.
