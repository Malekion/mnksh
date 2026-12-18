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
   In the room, tap the colored square next to your name to pick one of 9 colors (magenta, pink and yellow are kept for the game itself). Colors someone else took are crossed out.
4. The host keeps the game open until the match ends.

**Tables:** the home page lists every table, open or private, waiting or already playing. Tap **Join** on an open table that has a free seat, or **Watch** on any table to spectate it.

**Spectators:** type the room code and tap **Watch** instead of **Join private game** (or tap **Watch** in the Tables list). You can enter the lobby or a game that already started, without taking a seat. You see the table but never anyone's hidden cards, and you can't play, react or change anything.

Players can be on different networks or in different houses. The game connects you over the internet.

### Advanced options (on the Create game page)

- **Timed game**
  - **Fast:** short turn timers. Late players can be forced to draw.
  - **Normal:** every turn timer is twice as long.
  - **Unticked:** no timers, and nobody can be forced. Everyone waits for the player whose turn it is.
  - There's no wait between turns: the next player can play as soon as the previous player finishes. Only bots wait: 2 seconds before each move.
- **Mode:** Free for all. Teams is coming soon.
- **Game end:** Score 100 (default) or Score 50, or 5 or 10 rounds. With a score limit, the game ends after the round where someone reaches it. The lowest total wins.

### Bots

The host taps **Add bot** on an empty seat. Each bot seat has its own level (**Easy**, **Normal**, **Hard** or **Very Hard**), so you can mix levels in one game. Akrm and Risha start as Hard, and every other bot starts as Normal. The host can change any bot's level and color on its seat.

- **All bots** wait 2 seconds before every move: drawing, swapping or discarding, using an ability, picking a target, and giving a card back. Burns wait a bit too (see each level). They go after the player closest to calling Stop: no cards first, then 1 card, then 2 cards. Otherwise they go after the lowest scores (anyone within 5 points of the lowest), and 3 times out of 4 after the single lowest score if there is one.
- **Easy:** only burns 7 and up, and only uses abilities of 7 and up. Keeps a drawn card of 6 or lower. Calls Stop only when it knows all its cards and has 6 or less. Gives away its highest card after a burn. Forgets a card after 3 turns, burns the wrong card 10% of the time, and waits 3 to 4 seconds before burning.
- **Normal:** uses abilities of 3 and up and keeps a drawn card of 4 or lower, swapping out a card of 8 or more that it knows first. Calls Stop only when it knows all its cards and has 5 or less. Gives away a card it hasn't seen after a burn. Forgets a card after 3 turns (25% chance to remember it for the round), burns the wrong card 10% of the time, and waits about 2 seconds before burning.
- **Hard:** uses every ability and judges which drawn cards are worth keeping, even a high card it expects to burn later. Calls Stop when it knows all its cards and is about 70% sure to win. Always gives a new card to a player with no cards when it plays A or 2. Burns the wrong card 3% of the time, but sometimes on purpose (never past its 2nd warning): to take away a known A or red King from a player down to 1 card, or to dump its own Q or black King when the next player is close to calling Stop. Swaps with J/Q when it holds a known card of 6 or more. Has a 40% chance to remember a card for the whole round, and waits about 1.5 seconds before burning.
- **Very Hard:** plays like Hard, but never forgets a card it has seen, burns in under a second, almost never burns the wrong card (1%), swaps with J/Q from a known card of 5 or more, and calls Stop when it is about 60% sure to win.
- **Bots talk back:** when the same player uses an ability on a bot's cards more than once in a round (spy, lock, toss, swap), the bot may answer with an emoji and a short line.

## Rules (short version)

- Everyone gets **4 face-down cards**, and every round starts with an empty Discard pile. Cards start in place: nothing flies around when a round begins. You can see your first two cards until the player after you draws their first card (they fade out then), even if someone swaps them into another hand. A card that replaces one of them stays hidden. Before your first draw, you can drag one of them onto the other to swap their places.
- A big yellow banner shows whose turn it is, and which ability is being used. A red banner shows who called STOP.
- Each seat shows how many cards that player has. Seats have a soft shadow. The player the game is waiting for (whose turn it is, or who owes a card back) gets a coloured outline, a glow and an animated ➜ arrow.
- When cards are swapped or given, they fly between the seats at a steady speed and grow a little while moving, so you can see what moved where.
- When a player sees another player's card, the card gets a dot in that player's colour, one dot per player. The dots go away when the card moves.
- J and Q can swap any two cards, even two in the same hand, yours too. That's how you clear the dots from your own cards.
- Any card you see through an action (swapping in your drawn card, peeking, spying, locking, the black King) stays face-up for you while it's on the table, until the next player draws. Then it fades back quietly.
- Cards used this turn (swapped, seen, locked, given) stay highlighted until the next player draws, then the highlight fades.
- Each seat shows **Mistake (0/3)**: green at 0, yellow at 1, red at 2.
- The turn timer is a row of pieces, one per second, that switch off as time runs out.
- Tap **AR / EN** at the top to switch between English and Egyptian Arabic. Each player picks their own language.
- A bar at the top right (where the old instruction bar was), in the colour of the player who just played, shows that player's last turn in one row: "Malek [4] → Risha [her 10 with a bin]" for a toss, "Malek [9] → Akrm [face-down card with an eye]" for a spy, "Malek [5] → Kassem [sideways card with a lock]" for a lock, "Malek [face-down] → [the card he threw, with a bin]" when he swapped from his hand, "Malek [recycle] [his 10 with a bin]" for a plain draw and discard, and "Malek [A] → Akrm [6 with a bin] [hand giving a card]" for an A/2. The bin always sits on the card that went to the Discard pile. Burns made during that turn follow, by any player: a flame overlapping the burned card, or a yellow mistake triangle for a wrong burn.
- **Chat:** tap the 💬 button at the top to open the chat and write to everyone at the table. Spectators can read it but not write. A red number shows unread messages.
- Tap the smiley next to your name to send a reaction (😂 🔥 😡 👏 😱 👍). It pops up over your seat for everyone. The angry 😡 also shows a random insult, either "يا حقيررر" or "يا معففن".
- On phones that support it, the game vibrates on your turn, when you get a penalty, and when someone burns your card.
- On your turn, tap the **Draw pile**. Then do one of these:
  - Drag the card onto one of your cards to **swap** them.
  - Drag it to the middle (the play area lights up when you can drop there) to **discard** it and use its **ability**.
- **Unlock (5, 6, J, Q, black K):** tapping a locked card with any of these abilities unlocks it instead of using the ability on it.
- **Burn and give:** when you burn another player's card you can give them one of your own cards even if it is locked; it arrives unlocked.
- **Lock (5, 6):** you see the card, and so does its owner, but nobody else does. Only the player who locked a card controls it, and its back turns that player's color. If the top Discard card matches a locked card and gets covered before the locker burns it, the card is shown to the whole table for 4 seconds, then it is unlocked. Its owner can't swap it, and only the locker can burn, toss or swap it. Each player can lock one card at a time: a new lock frees the old one. A player can have only 1 locked card in their hand: if they already have one, 5/6 only shows the card to everyone. The locked card's back takes the locker's color, with stripes in a darker shade of it. A player's last card can't be locked (5/6 only shows it to everyone), and a locked card unlocks by itself when it becomes its owner's last card.
- **Abilities:** cards an ability touched stay highlighted 5 seconds longer, fading out. A card you look at with 7 to 10 stays visible for 5 seconds, then fades over 3 seconds. Players who can't see the card watch its back flip up.
- At the end of a round, a duplicate that doesn't count gets a red X, both on the table and in the results. Two red Kings count −2 in total, not −4. A red King and a black King are not a pair: both count (18).
- To decide whether the Stop caller has the lowest total, every card counts, duplicates too. If you hold two Aces and the caller holds a single 2, that's a tie (2 and 2), so the caller gets no +20. At scoring, you still get only 1 point for your Aces.
- From round 2, the results show a table of every player's points in each round. Each round shows how much the score really changed, so the rounds always add up to the total, even when the 0 minimum kicks in.
- When the game ends, the winner's seat gets a big WINNER label and confetti. The host taps **Play again** to start a new game in the same room, with the same players and colors.
- The log shows every player's name in their color.
- **Give a card:** after you burn another player's card, give them one of your cards, a card you locked, or a card from the Draw pile (tap the Draw pile, then their seat). With A or 2, if the player has no cards, tap the Draw pile, then their seat.
- **Values:** A = 1, 2–10 = face value, J = 10, Q = 15, K = 20, **red King = −2**.
- **Burn:** when the top Discard card matches a card on the table, anyone can drag that card onto the Discard pile.
  - If you burn your own card by mistake, it still goes to the Discard pile. You get a new face-down card in its place and a warning. The new card flashes a red ⚠.
  - If you burn another player's card by mistake, they see two new cards and keep one. You get the other one as your penalty card, without seeing it.
  - During an A, 2, 3 or 4 ability, dragging an opponent's card to the Discard pile uses the ability. If that card matches the Discard pile, it's a burn instead: you give them a card and your ability ends.
  - Each wrong burn is a mistake and also gives you the penalty card. The 1st mistake adds 2 points to your round score, the 2nd adds 4 points, and on the 3rd you're out of the round.
- **Stop streak:** if you call Stop correctly 2 or more rounds in a row, each of those rounds takes 5 points off your total. Scores never go below 0.
- When your turn starts, you can draw right away.
- Nobody can call **Stop** until every player has played 3 turns.
- Tap **How to play** in the game for a short how-to and the key terms (Burn, Lock / Unlock, Blind swap, Seen dots), or **Card abilities** for a quick list of what every card does. On phones these buttons are called **Rules** and **Abilities**.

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

## Version label (home page)

The home page shows the live version under the logo, for example `Ver. 17.0R - 12/18/2026`.
It is set in one line near the end of `<head>` in index.html: `window.MK_VER="Ver. 17.0R - 12/18/2026";`

Every time you push an update to this repo, change that line first:
- **Number:** add 1 to the main number for each live update (17 → 18). A second update on the same day adds to the part after the dot (18.0 → 18.1).
- **Letter:** `R` if Risha made the update, `M` if Malekion made it.
- **Date:** the day of the push, as MM/DD/YYYY.
