# MNKSH 🃏

*lw bt7b skrew .. di version agmd*

An online card game in the style of Skrew, for 2 to 6 players. You can fill empty seats with bots. Play in the browser on phone or PC. You don't need an account or to install anything.

- **On PC:** a round table with big cards. Players sit around the table in turn order, and you sit at the bottom.
- **On phone:** a compact layout made for one hand.

PC and phone players can join the same game. On a computer, the 📱 / 🖥️ button in the top bar switches between the two layouts, and the game remembers your choice.

<p align="center"><img src="screenshot-pc.jpg" alt="Mnksh on PC: 6 players around a round table" width="720"></p>
<p align="center"><img src="screenshot.png" alt="Mnksh on phone" width="260"></p>

## ▶ Play now

**👉 [Play Mnksh in your browser](https://malekion.github.io/mnksh/)**

## How to play with friends

1. Everyone opens the game and types their name.
2. One player taps **Create game** and shares the room code, or the invite link.
3. Everyone else types the code and taps **Join private game**.
4. The host keeps the game open until the match ends.

Players can be on different networks or in different houses. The game connects you over the internet.

### Advanced options (on the Create game page)

- **Timed game**
  - **Fast:** short turn timers. Late players can be forced to draw.
  - **Normal:** every timer and cooldown is twice as long.
  - **Unticked:** no timers or cooldowns, and nobody can be forced. Everyone waits for the player whose turn it is.
- **Mode:** Free for all. Teams is coming soon.
- **Bot difficulty**
  - **Easy:** only burns 7 and up, and only tries to lower its own cards. Forgets a card after 3 turns, and sometimes burns the wrong card.
  - **Normal:** uses every ability and goes after the lowest scores. Forgets a card after 3 turns, sometimes burns the wrong card, and waits 1 second before burning.
  - **Hard:** never burns the wrong card and has a 50% chance to forget a card after 3 turns. Waits 1 second before burning. Goes after any player with 2 cards or fewer, otherwise the lowest score.
- **Instruction bar:** shows what to do next and what each ability does. Off by default.
- **Game end:** Score 100 (default) or Score 50, or 5 or 10 rounds. With a score limit, the game ends after the round where someone reaches it. The lowest total wins.

## Rules (short version)

- Everyone gets **4 face-down cards**, and every round starts with an empty Discard pile. You can see your first two cards until you draw your first card, even if someone swaps them into another hand. A card that replaces one of them stays hidden.
- On your turn, tap the **Draw pile**. Then do one of these:
  - Drag the card onto one of your cards to **swap** them.
  - Drag it to the middle (the play area lights up when you can drop there) to **discard** it and use its **ability**.
- **Lock (5, 6):** only the player who locked a card controls it, and its back turns that player's color. Its owner can't swap it, and only the locker can burn, toss or swap it. Each player can lock one card at a time: a new lock frees the old one.
- **Abilities:** cards an ability touched stay highlighted 5 seconds longer, fading out. A card you look at with 7 to 10 stays visible for 5 seconds, then fades over 3 seconds.
- At the end of a round, a duplicate that doesn't count gets a red X.
- **Give a card:** after you burn another player's card, give them one of your cards, a card you locked, or a card from the Draw pile (tap the Draw pile, then their seat). With A or 2, if the player has no cards, tap the Draw pile, then their seat.
- **Values:** A = 1, 2–10 = face value, J = 10, Q = 15, K = 20, **red King = −2**.
- **Burn:** when the top Discard card matches a card on the table, anyone can drag that card onto the Discard pile.
  - If you burn your own card by mistake, it still goes to the Discard pile. You get a new face-down card in its place and a warning. The new card flashes a red ⚠.
  - During an A, 2, 3 or 4 ability, dragging an opponent's card to the Discard pile uses the ability. If that card matches the Discard pile, it's a burn instead, and you give them one of your cards.
  - 3 warnings and you're out of the round.
- When your turn starts, you can draw right away.
- Nobody can call **Stop** until every player has played 3 turns.
- Tap **How to play** in the game for the full rules and every card ability.

## Play offline / host on your own PC (Windows)

1. Download this repo: **Code → Download ZIP**, then unzip it.
2. Double-click **`Play Mnksh.bat`**.
   It starts a small local server at `http://localhost:8642` and opens the game.
   Close the small minimized window to stop the server.
3. Or just open `index.html` in any browser.

Online multiplayer still needs internet.

## Tech notes

- The whole game is one self-contained file: `index.html` (React, bundled).
- The PC round-table layout is a CSS layer (`<style id="mnksh-pc">`) that turns on when `<html>` has the `pc` class. A small script (`<script id="mnksh-layout">`) picks the layout:
  - your saved choice, if you made one;
  - otherwise PC when running locally;
  - otherwise PC on screens at least 1000×560.
  
  Screens under 700px wide always use the phone layout.
- Players connect to each other directly with **WebRTC**.
- The game uses [ntfy.envs.net](https://ntfy.envs.net) to find rooms and set up connections, and public STUN/TURN servers to get through strict networks. There's no backend to run.
