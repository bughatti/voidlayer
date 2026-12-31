# VoidLayer - Layer Hop, Gathering & Treasure Map

**Works on:** WoW Midnight · WoW Forever (Layers: WoW Forever only)

> **One addon now (December 30, 2026): VoidLayer brings together layer hopping (VoidLayer), herb, ore and skinning nodes (was VoidGather) and rares, treasures and camps (was VoidSweep).** Your node spots, earnings, goals, treasure finds and settings move over by themselves the first time VoidLayer loads. Updating VoidGather or VoidSweep in the CurseForge app installs VoidLayer for you. Don't want a part? Turn it off (see Parts below): a part you turn off runs nothing at all.
>
> **Why one addon:** all three find things in the same world, on the same layers, shared over the same Void network, so they are one addon now, not three downloads: one install, one update, one map button.

> **Please update (December 26, 2026):** on WoW Forever, the shared Void channel has lately been crowded and appears to be griefed by competing addons, so we redesigned it: from December 31 the Void network moves to a new channel every hour. Versions from before December 24 can't follow it: they stay behind on the old channel and share with far fewer players. Update all your Void addons in the CurseForge app. This version also keeps your Void online count after a /reload.

## Parts

Three parts, each with a checkbox. Open them from the **Void minimap button: VoidLayer, Parts...** (on WoW Forever also VoidLayer's page in the Void hub). From the map button's menu: **Parts...**. A change takes a reload; a part you turn off runs nothing and keeps its settings.

- **Layers** (WoW Forever): your layer, one-click hops, rares on other layers.
- **Gathering**: herb, ore, skinning and lumber nodes on your map, what they earn you, skill-ups and goals.
- **Treasures & camps**: rares, chests, campfires and wanderers on your map, shared with other players.

If you used VoidLayer, VoidGather or VoidSweep before, the same parts stay on. A fresh install starts with every part off and says where to turn them on.

---

## Layers (WoW Forever)

**See which layer you're on, hop to another with one click, and know when a rare is up on a layer you're not on.**

WoW Forever splits busy zones into layers: copies of the same zone with different players, rares and herbs. VoidLayer shows your layer under the minimap and moves you to another one when you want: a rare is up over there, your node was taken, the zone is crowded.

### Your layer, always in view
- **Under the minimap:** "Layer 512". Since the game update of November 20 a layer can no longer be read off the NPCs around you (every NPC now carries a number of its own), so **VoidLayer names your layer and the game itself keeps the name right**: when the game moves you (a world refresh or a hop) you get a new name; when Void players turn out to be on one layer (you see each other, or you group up) you all take one name; a hop gives you your helper's name. Nothing to target, it's there as soon as you arrive. Hover it for the other layers Void players are on in your zone. An orange dot means a rare is up on another layer. Click it for the window
- **Players seen on this layer:** every player your nameplates, target or mouseover picked up in the last 15 minutes, and how many are the other faction. You only ever see players on your own layer, so they're all on it. It's a minimum, not everyone: the game gives addons no full count
- **The quietest layer:** next to "Players seen" the window says which layer of your zone is quietest. Void players on other layers send how many players they've seen there; the fewest wins (or "yours", when yours is). Each layer in the list shows its count. Only layers with a Void player on them can be compared

### Your layer, zone to zone
- Every zone has its own layers, and walking over a zone border keeps the one you're on: walk from the Barrens into Ashenvale and back, and your Barrens layer keeps its name (measured)
- When you cross a zone line on your own, VoidLayer remembers which layers are yours on each side. The window says **"Same layer as The Barrens 512"**
- **Rares next door on your layer:** a rare up in the next zone on your number there shows in the window and in chat: walk over, no hop needed
- Other VoidLayer players' crossings show too, in grey ("Other Void players went on to Stonetalon 704"). They may not be yours: a world refresh moves only the zone you're in

### Fresh camp: farm the same spot on another layer
- A hop doesn't move you: the world around you becomes the other layer's copy. So after you clear a pack, the same spot on another layer can still be full
- When a pack dies around you (five mobs close together), VoidLayer notes the spot as cleared on your layer and tells the VoidLayer players in your zone (when, on a rough grid; never anyone's position)
- **Fresh layer** in the window hops you to the layer where nobody reported clearing your spot, or reported it longest ago. A layer you cleared it on yourself in the last 10 minutes is skipped. Each other layer in the window shows "spot cleared 4m ago" when someone reported it
- Clear a camp and a Void player on such a layer can bring you over: VoidLayer asks "Hop there?" (after the fight). One click
- Not a promise: only VoidLayer players report clears, and respawn times differ
- **In a party, Fresh layer becomes Move group:** one click takes the whole party to a fresh layer. Anyone in the party can start it. The others keep playing together while you hop through a Void player; then they're invited over to your new layer. Party members without VoidLayer get a whisper and a plain invite. Nobody leaves the group until a layer to go to is found, and a failed or cancelled move calls everyone back

### World refresh: a new layer, solo
- Now and then the game says "The world around you will refresh in 9 Minutes": it's going to move you to another layer in the zone you're in. VoidLayer counts it down under the minimap and in the window, and warns you in chat (louder if you just hopped, because that hop won't hold)
- **New layer now** in the window does it right away: solo, no group or helper needed. The game picks the layer

### Hop with one click
- **Hop** next to any other layer in your zone, or **Fresh layer**: it picks the layer where the mobs around you are most likely up, and with no reports any layer a Void player can bring you to
- A Void player on that layer sends you a quick group invite. VoidLayer accepts only that one invite, checks that your layer really changed and leaves the group again. If someone doesn't answer or you didn't move, it tries the next one
- **No clicks:** the invite you asked for is accepted on its own, and the game's tank / healer / damage window closes itself
- **One hop every 5 minutes,** the game's own limit. The window counts it down
- **Only layers you can actually get to:** a layer shows while a Void player there can bring you over. One who answers busy (in a group, in combat, or helping turned off) or doesn't answer drops out until they say they can again, and the layer leaves the list. At most 4 layers, so the window stays small
- **Works out of the box:** every Void addon player can bring others over unless they turn it off, so nobody has to post in chat or wait for a stranger to notice them. The more players run it, the more layers you can reach

### In a group, but on another layer than the leader
- Joining a group puts you on the leader's layer, but not always: someone who joined earlier, or crossed a zone line, can end up on another one, and then the group can't see each other
- VoidLayer notices: when the leader is in your zone the game itself says whether you're on their layer; otherwise it goes by the leader's VoidLayer, or by the leader standing right next to you while you can't see them. It says so in chat once and points you to **Group hop**
- **Group hop** (in a party or a raid led by someone else) leaves the group and gets you re-invited, which puts you on the leader's layer: automatic when the leader runs VoidLayer, otherwise the leader gets a whisper asking for the invite. Only you leave; never in combat or inside dungeons

### Rares on other layers
- When a Void player sees a rare, every Void player in that zone hears about it: its name, which layer, how much health it has left, how long ago, and when it dies
- **On another layer?** "Rare X is up on Layer 704. Hop there?" One click, and a Void player there brings you over. Asked only when someone there can
- **No wasted hops:** every group invite tells the game whether the inviter is on your layer. When a helper turns out to be on your layer already, VoidLayer turns the invite down at once and asks the next one, and the two of you share one layer name from then on
- **On yours?** A line in chat with where it was seen
- In the window, a rare up on a layer you can get to shows in that layer's row, by name, with its **Hop**. **Rares on your layer** lists the ones you can walk to (at most 3)

### Helping others change layer
- When a Void player on your layer asks, you send them a quick group invite. The group ends on its own after 3 minutes, and you get a line in chat each time
- **Only while you're solo, out of combat and outside dungeons,** at most once every 2 minutes and 8 times an hour
- **Help others change layer** behind the gear in the window turns it off. It's **one switch for every Void addon you have**: **Help Void layer hopping** under VoidLayer in the Void minimap button does the same, and so do the boxes in VoidMap's and VoidHonor's settings
- **Only want to help while you're away?** Tick **Help only while I'm away (AFK)** right under it: you send hop invites only while you're flagged AFK
- **`/vl stats`** shows how your hops went and how many players you brought over

### Host from your Group Finder listing (optional)
- Turn on **Host from my Group Finder listing** behind the gear, then post a Group Finder listing (Custom, a note with the word "layer", e.g. **Layer swap - whisper inv**)
- While it's up, anyone who whispers you **inv**, **layer** or **swap**, or clicks Group Invite on your listing, gets an invite onto your layer: **no addon needed on their side**
- You never leave the group, so your listing stays yours (it follows the group). A guest still with you after a minute gets a **Remove** button for you to click
- Same limits as helping: solo, out of combat, outside dungeons. Friends' and guildmates' invites are never touched

### VoidNet: one network for every Void addon
- VoidLayer, VoidSweep, VoidQuest, VoidGather, VoidBounty and VoidDungeon players of your faction find each other through **one** hidden chat channel (one per faction: you can't group with the other faction anyway). Its name and password change every hour, and it has backups
- **Every one of them can bring you over**, not only VoidLayer players: the other Void addons carry the same layer helper, so the more Void players there are, the more layers you can reach
- **Hard to break:** if someone takes the channel over, bans or kicks Void players or changes its password, everyone moves to a backup and that player is ignored for 24 hours. Nothing is shown as a list of names
- Messages go by hidden addon whispers: like any whisper, the player who gets one can see which character sent it. Only the player whose group you join sees your name in game
- **What's kept on your computer:** the Void players you heard from in the last 2 hours (names and a time, deleted after 2 hours, never shown or shared) and players marked for attacking the channel (24 hours)
- Players on a version from before December 22, 2026 only reach each other: the old channel is gone (it used up one of the chat channel slots the game allows)
- The Void **Players online** box shows **VoidNet** (every Void player online, each counted once) and **Layer helpers** under it

---

## Gathering

**Remembers every mining, herb, skinning and lumber spot you gather, shares them with other players, and shows them all on your map.**

Gathering builds your gathering routes as you play. Every vein, herb, skinnable spot and tree you chop is saved to your world map and minimap. Spots found by other Void players arrive automatically, so you can find nodes in zones you've never farmed. It works in WoW Forever and in Midnight.

### Your spots, on your map
- **Saved automatically** — gather a node and its spot appears on the world map and minimap, named ("Copper Vein", "Peacebloom", "Thalassian Lumber")
- **Point at a dot, save the node** — hover a herb or ore dot on your minimap (Find Herbs / Find Minerals) and Gathering saves that node where the dot is, without gathering it, and shares it like your other spots. Its tooltip says "You saw a node here"; gather there later and it becomes a normal spot
- **Lumber too** — Midnight's housing lumber counts, no profession needed
- **Settles on the exact spot** — gathering the same node again refines its position instead of adding a duplicate
- **Stays out of your way** — small colored diamonds (blue mining, green herbs, white skinning, teal lumber) drawn underneath quest markers, flight points and entrances
- **Only your professions** — spots for professions you don't have stay hidden (lumber always shows); switch it off in the settings window
- **Click a pin for a waypoint** — Blizzard's waypoint and arrow, cleared when you arrive
- **Minimap pins** are small and see-through so the map shows through, and fade near the edge so close spots stand out. Pick their size and opacity from the world map button
- **Never on top of the game's dots** — while Find Herbs or Find Minerals is on, those spots are marked with four small ticks around them, so the game's yellow dot for a live node shows in the middle and its tooltip still works

### Skill-ups: where to level Herbalism and Mining
- **Pins show if they still give you skill**, in the profession window's colors: an **orange** outline always gives a point, **yellow** usually, **green** rarely, and **grey** never (grey pins fade). Black means no skill info, such as an older expansion's node
- **Uses your real Midnight skill** and the game's own skill thresholds for each node
- **Where to go**: the settings window shows your skill, what gives points right now, and a **Go:** button that sets a waypoint to the best known spot. `/vg best` does the same from chat
- **"Only nodes that give skill"** in the settings window hides the grey ones
- Turns itself off once you're maxed, so farming pins don't all go grey

### Shared with other players
- **Not an empty map on day one** — Gathering comes with known spots for the zones its players have gathered in (WoW Forever and retail), faded like shared spots. They become yours once you gather there
- **Live sharing** — when another Gathering player gathers a new spot on your realm, it shows up on your map
- **Zone catch-up** — entering a zone asks other players for the spots they know there
- **Easy to tell apart** — shared spots are smaller and faded, brighten once a second player confirms them, and become yours once you gather there
- **Hover a shared pin** to see who found it and when
- **Who's here** — entering a zone tells you how many other Void players are in it (`/vg here` asks any time)
- **Players-here box** — a small box you can drag anywhere that keeps that count on screen, updated as people come and go (on WoW Forever its **VoidNet** line counts every Void addon player online, each once). Tick it in the settings window or `/vg box`
- **Turn sharing off** any time with `/vg share` or the settings window
- **Help other players change layer (WoW Forever)** — Gathering carries the Void layer helper: when a Void player on your layer asks (from VoidLayer or Treasures), you send them a quick group invite that ends on its own, only while you're solo and out of combat. A short pop-up says so once. **Help Void layer hopping** in the Void hub's quick switches turns it off (one switch for every Void addon)

### What your gathering is worth
- **Gold per hour** — every herb, ore, skin, lumber and fish you loot is priced as it lands in your bags, and the session total and gold per hour add up as you go
- **A small box you can put anywhere** — tick "Earnings box on screen" in the settings window (or `/vg earn`), then drag it where you like. Hover it for the split by profession and your most valuable items; right-click to start a new session
- **Fair hourly rate** — only time spent gathering counts. A break of more than 5 minutes (flying back to town, a dungeon, AFK) is left out
- **Best zones** — every zone keeps a running gold-per-hour record across your sessions, so `/vg earn zones` shows where gathering pays best for you. `/vg earn history` lists your recent sessions
- **Prices** come from VoidAH's auction data, Auctionator or TSM if you have one, otherwise the vendor price. Soulbound loot has no price and isn't counted

### Sell it or craft it?
- **Hover a herb, ore, leather or cooking ingredient** and the tooltip shows its sell price and what each piece is worth turned into something else: a potion, flask, mulch, ingot, armor kit or food. The best three, with the profession that makes them, and "you can make it" when you know the recipe
- **The earnings box shows it too** — hover it and items worth more crafted show that value in green, plus what your whole session would be worth crafted
- **Every Midnight recipe** comes from the game's own data; values use your auction prices (VoidAH, Auctionator or TSM) and are left out when a price is missing, so you never see a guess. Crafting bonuses aren't counted, so real crafts can come out a bit better
- Turn the tooltip lines off in the settings window

### Gathering for your other characters
- **It knows what your alts craft** — open a profession window once on each character and Gathering saves the recipes it has learned. From then on, hovering a herb or ore on any of your characters names who crafts what from it ("Vede: Harandar Celebration, 3 each")
- **Crafting goals, every profession** — in any recipe's profession window click **Set a crafting goal** (or **Add a goal** in the settings window) and pick how many to craft: food, potions, inks, enchants, gear. The earnings box then lists the materials still missing, on every character, the ones you gather first: "Azeroot 9/15"
- **The list clears itself** — a material leaves the box once you have enough, the goal says "all in, craft on Vede" when everything's there, and it counts down as you craft
- **Counts every character** — your bags, bank and warband bank, plus what your other characters held the last time you played them (with VoidBags installed, their bags count right away)
- **Moves materials to whoever crafts with them** (with VoidBags) — at the bank, the Warband tab's **Deposit for crafters** puts in every material your other characters craft with (their crafting goals first), keeping what the character you're on uses itself; **Take my materials** brings back what this character crafts with. Only real crafting materials move, never potions or food, and a profession a character has never leveled doesn't count

### Gathering HUD
- **Your minimap, big and see-through in front of you** and turning with you, so the game's own herb and ore dots (Find Herbs / Find Minerals) float around you while you fly, with Gathering's spots on top
- **Click-through** while you play; **hold Shift** over it to see what a dot is. **Move HUD** in the settings window to place it, three sizes, and how much of the map shows underneath
- **Nothing gets lost** — the minimap's buttons wait where it normally sits, and turning the HUD off puts everything back, zoom and rotation included
- **A compass** on its rim (N, E, S, W turning with you) and your heading above it
- **Treasures' rares and treasures** show on it too, if you have Treasures
- Key binding (Keybindings > AddOns > Gathering), `/vg hud`, or the settings window. It switches outside combat

### Gathering helpers
- **Session loot tally** — what you've gathered this session, with an hourly rate
- **Auto-switch Find Minerals / Find Herbs** (optional) — for miner-herbalists where only one tracker can run at a time; it only flips while you're moving and out of combat, every 5 seconds by default (3, 5, 8 or 10 in the settings window)

### Settings window
- **Open it from the Void hub icon by your minimap, the button on the world map, or `/vg options`.** Drag the title bar to move it; the x or Esc closes it. It has your skill-ups and where to go, show/hide filters for mining, herbs, skinning and lumber (with counts for the zone), "only nodes that give skill", "only my professions", world map dots, minimap pins (with size and opacity), auto-switch, sharing, the earnings and players-here boxes, item tooltips and the gathering HUD

---

## Treasures & camps

**A live map radar: rares, world bosses, treasures and lore that are up right now, with one click to get there.**

Treasures reads the game's own live spawn markers, so its pins show what's actually up right now, with the rare's health. It remembers every spot it has seen, shares spots and rare sightings between players, and hides treasures you've already looted. Click any pin for directions. On WoW Forever it spots rares from nameplates, your target and your mouseover, finds treasure chests and supplies (locked or not, and which ones somebody already opened), and tells you which campfires are worth sitting at.

### Live, not static
- **Up right now** — rares, world bosses, treasures and lore objects near you get a bright pin with a white ring; hover a rare to see its health
- **World bosses zone-wide** — the zone's world boss and events show as soon as you open the map, wherever you're standing
- **Remembers what it has seen** — once Treasures spots something, its pin stays on your map even after you fly away
- **Starter map included** — a fresh install already knows over 350 Midnight rares, treasures, world bosses and lore spots captured in game, and over 300 WoW Forever rares

### Shared between players
- **Spots others find** — when another Treasures player on your realm finds a rare, treasure or lore spot, it's added to your map too, so you can find places you've never been. On WoW Forever spots spread from player to player like a torrent, so you get the ones found while you were offline too
- **Zone catch-up** — entering a zone asks other players for the spots they know there
- **Easy to tell apart** — hover a dot to see whether it's your own spot or another player's, and whether a second player confirmed it; it becomes yours once you see it yourself
- **Rare sightings** — when another player sees a rare up, it lights up on your map for a few minutes
- **Hover a shared pin** to see when it was found and how many players confirmed it
- **Who's here** — entering a zone tells you how many other Void players are in it (`/vsw here` asks any time)
- **Players-here box** — a small box you can drag anywhere that keeps that count on screen, updated as people come and go (on WoW Forever its **VoidNet** line counts every Void addon player online, each once). Turn it on in the map menu or with `/vsw box`

### Clean map
- **One small colored dot per category** — red rares, orange world bosses, yellow treasures, purple lore, and on WoW Forever pink supplies. Every dot has the same size and brightness; a thin white ring means it's up right now, and its tooltip says the rest
- **Delve treasure that moves every run** (like the blue bags) — each spot you find it in gets a light-blue dot; once it's turned up in the same spot on **3 different visits** the dot turns **dark green**, meaning "it's usually here". Bags with no minimap icon count too — they're recorded when you open them
- **Looted treasures disappear** automatically
- **Rares never disappear** — they respawn, so a rare you've killed stays on your map and gets its white ring again when it's back
- **Click a pin for directions** — sets Blizzard's waypoint and arrow, cleared when you arrive. On another continent it points you to the right portal first, then on to the spot
- **Minimap pins** for remembered spots near you. They also show on Gathering's gathering HUD

### Map menu
- **A button on the world map** to show or hide each category (with collected/total counts for the zone), completed treasures, minimap pins, sharing and the players-here box

### WoW Forever
- **Every Classic rare on your map** — over 300 rares (Humar the Pridelord, Rocklance, Takk the Leaper and the rest) with a pin where they spawn, one pin per rare. Click for directions.
- **Rares light up when seen:** the Classic world has no live rare markers, so Treasures watches nameplates, your target and your mouseover. A rare you see gets the bright ring for 5 minutes ("UP · seen 1 min ago"), and a kill is remembered for 2 hours ("Killed 12 min ago") so you can guess when it's back. Sightings are shared with other Void players, and a kill on your layer reaches players who log in later too (a kill on another layer doesn't mark it dead for you). Once two players have seen a rare come back after a kill, its tooltip says "Usually back after about 30 min". Where you stood when you first see a rare whose spot Void players haven't confirmed yet is saved and shared, so its pin moves to where players really meet it.
- **Treasure chests and supplies:** WoW Forever has no chest markers, so Treasures sees a chest the way you do: hover it, walk up to it or open it. Battered and Solid Chests, footlockers, strongboxes and the rest get a yellow dot; **supplies** (Food Crates, barrels of milk and water, Weapon and Armor Crates) their own pink one. A chest you or another Void player saw in the last 15 minutes gets the white ring, with **Locked** (from its tooltip, or because you just picked its lock) and how long ago; one somebody opened says so for 30 minutes, so nobody runs to an empty spot. Opening one where nobody knew a chest could be saves that spot; to see the spots you opened chests at, turn on **Chests I opened before** in the map menu (off by default, so a rogue leveling Lockpicking on footlockers doesn't end up with a dot for every one). **Possible spots** (every place one can appear, from VoidDB) are off by default: turn them on in the map menu or with `/vsw chests`
- **Wandering quest NPCs:** some quest givers walk a long road (Rexxar in Desolace walks about 10,000 yards a loop). When you or another Void player of your faction sees one, a green pin shows where, with how long ago, for 20 minutes. When nobody has seen it lately, its usual road is drawn as small green dots, but only for NPCs that Void players have seen on that road on WoW Forever. Never the other faction's, never one whose quests you've all done. Turn them off in the map menu (Wandering NPCs).
- **Rares in dungeons and raids:** a rare (or rare elite) that shows up on a nameplate, your target or your mouseover plays a sound and says "Blind Hunter is here!", once per rare per run. Inside, there's no map pin and nothing is shared (every group has its own copy of the dungeon). With **VoidGPS**, its rare popup does this instead, so you never get two alerts.
- **Is this campfire worth sitting at?** Walk up to a player's campfire and a small box tells you, for *you*: "Worth sitting: 3 new buffs", or "Nothing new for you here". Each camp item gets a line: **NEW** with what you'd gain at your level (+8% stats, +21 Stamina...), **have** (minutes left), **covered** (your class buff of that kind already gives it, and they don't stack), **no use** (Intellect on a rogue, the other faction's banner) or **wait** (the tent's rested XP is on cooldown). While you rest it counts down to your buffs. Hovering a camp item adds the same verdict to its tooltip.
- **Campfires on your map:** when a Treasures player sits at a campfire, every Void player sees a fire icon on the world map and minimap. It goes away 10 minutes after the last player there reported it. Hover it for what's at the fire, judged for you, and which layer it's on; click it for the way there. A fire in your zone with a buff that's **NEW** for you brings up a small popup with how far it is, **Go**, and **Hop** when it's on another layer. Turn the icons, your own sharing or the popup off in the map's Treasures menu.
- **Sleeping bag invites:** unroll your Cozy Sleeping Bag and whispers with "bag" get a party invite for 15 minutes, with a whisper back saying where your bag is, with map coordinates ("Durotar (45.6, 13.1)") (never a plain "inv", one invite per player per bag). The camp box gets a **Bag** button: one click says it in /say and puts a star on you so they can find you; right-click takes the star off
- **Layers:** a rare a Void player sees on another layer of your zone asks "Hop there?", and one click brings you over with a Void player's help (`/vsw hop` hops to any other layer). Every Treasures player can bring others over: when one on your layer asks, you send a quick group invite that ends on its own (only while you're solo and out of combat, at most once every 2 minutes); **Help Void layer hopping** in the Void hub's quick switches turns that off (one switch for every Void addon). For a layer window, your layer under the minimap and one-click hops, add **VoidLayer**: it's on the same network.

---

## Slash Commands

Everything has a button; these are there if you like typing.

### Layers

You rarely need them: click your layer under the minimap.

| Command | What it does |
|---|---|
| `/vl` | Open or close the window |
| `/vl hop` | Hop to any other layer in your zone (`/vl hop 704` for Layer 704) |
| `/vl host` | Help others change layer: on or off |
| `/vl layers` | The layers in your zone, in chat |
| `/vl net` | Check that messages to other Void players get through (and how many bounced) |
| `/vl stats` | How your hops went, and how many players you brought over |

### Gathering

| Command | What it does |
|---|---|
| `/vg` | Show all commands |
| `/vg options` | Open the settings window |
| `/vg best` | Waypoint to the best known spot for your Herbalism or Mining skill-ups |
| `/vg zone` | How many spots are known in this zone (yours and shared) |
| `/vg stats` | This session's gathered loot |
| `/vg reset` | Start a new session (loot tally and earnings) |
| `/vg earn` | Earnings box on or off |
| `/vg earn zones` | Best gold per hour by zone, from all your sessions |
| `/vg earn history` | Your recent sessions |
| `/vg mining` · `/vg herb` · `/vg skin` · `/vg lumber` | Show or hide that kind of pin |
| `/vg minimap` | Minimap pins on or off |
| `/vg track` | Auto-switch Find Minerals / Find Herbs on or off |
| `/vg share` | Share spots with other players on or off |
| `/vg here` | How many other Void players are in your zone |
| `/vg box` | Players-here box on or off |
| `/vg hud` | Gathering HUD on or off · `/vg hud move` to place it |
| `/vg net` | Check that sharing works on your realm, and see how many other Void players are online there |

### Treasures & camps

| Command | What it does |
|---|---|
| `/vsw` | Open the map and say how many things are up and remembered |
| `/vsw rare` · `/vsw chest` · `/vsw worldboss` · `/vsw lore` · `/vsw supply` | Show or hide that category (supplies: WoW Forever) |
| `/vsw completed` | Show or hide treasures you've already looted |
| `/vsw minimap` | Minimap pins on or off |
| `/vsw sync` | Sharing with other players on or off |
| `/vsw here` | How many other Void players are in your zone |
| `/vsw box` | Players-here box on or off |
| `/vsw net` | Check that sharing works on your realm, and see how many other Void players are online there |
| `/vsw camp` | WoW Forever: the campfire box on or off |
| `/vsw bag` | WoW Forever: sleeping bag invites on or off |
| `/vsw chests` | WoW Forever: possible chest and supply spots on or off |
| `/vsw layers` | WoW Forever: the layers in your zone (VoidLayer's window if you have it) |
| `/vsw spawns` | List the treasure spots recorded for the delve you're in |
| `/vsw clear` | Forget every spot Treasures has learned or been sent |

---

## Privacy & Data

- **What's shared:** the kind of spot (mining, herb, skinning or lumber), the zone, its map position and the node's name. Nothing about your character, bags or gold. Your earnings stay on your computer.
- Other players see the character name that shared a spot, the same as any addon message.
- Shared spots only come from players' own gathers, never passed along second-hand, so one bad report can't spread.
- **VoidNet (WoW Forever):** Gathering, VoidLayer, Treasures, VoidQuest, VoidBounty and VoidDungeon players of your faction meet in **one** hidden channel whose name and password change every hour, with backups. If someone takes it over, bans or kicks Void players or changes its password, everyone moves to a backup and that player is ignored for 24 hours. Older Gathering versions are still reached through the old channel, which goes 30 days after the last one updates.
- **Kept on your computer (WoW Forever):** the Void players you heard from in the last 2 hours (names and a time, deleted after 2 hours, never shown or shared) and players marked for attacking the channel (24 hours).
- With sharing off, Gathering sends and receives nothing.

- **What's shared:** spots Treasures finds (their name, kind, zone and map position), and when you see a rare or world boss up, which one and its health. On WoW Forever also the chests and supplies you see or open (which one, its spot from VoidDB, locked or not, and the layer number), and when you saw a rare killed (and the layer number), and how many minutes a rare stayed down before you saw it again (rounded: 5, 10, 15, 20, 30 ... minutes). And where you stood when you first saw a rare whose spot Void players haven't confirmed yet (once per rare). Nothing about your character, bags or gold.
- **How:** by hidden addon whisper, one player at a time. Like any whisper, the player who gets it can see which character sent it. "It's up" alerts go out live; that's what they're for.
- **Passed on (WoW Forever):** a spot two players agree on, and a kill time, is passed along by the players who have it; whoever gets it from them sees their name, not yours. One player's spot alone isn't passed on, so a single bad report can't spread. Votes are counted with a one-way code, not names; a spot keeps its finder's name only when an older Treasures reported it directly.
- **VoidNet, one network for the Void addons (WoW Forever):** Treasures, VoidLayer, VoidQuest, Gathering, VoidBounty and VoidDungeon players of your faction meet in **one** hidden channel whose name and password change every hour, with backups. Spots, kill times and respawn times ride it.
- **Hard to break:** if someone takes the channel over, bans or kicks Void players or changes its password, everyone moves to a backup and that player is ignored for 24 hours. Nothing is shown as a list of names.
- **Kept on your computer:** the Void players you heard from in the last 2 hours (names and a time, deleted after 2 hours, never shown or shared) and players marked for attacking the channel (24 hours).
- **Older Treasures versions only reach each other.** Since December 22, 2026 the old channel is gone: it used up one of the chat channel slots the game allows. The old spot messages stop by themselves once no older version has been seen for 30 days (they start again if one shows up); `/vsw net` shows when one was last heard.
- With sharing off (`/vsw sync`), Treasures sends and takes nothing, and only your own sightings show.

---

## Good to Know

- **There's no "go to layer X" in the game.** To reach a chosen layer you join a group whose leader is on it, which is what a hop does. You can't pick a layer nobody you can reach is on.
- **Hops work within your own server group.** If leaving the group ever sends you back to your old layer, VoidLayer notices and keeps you in the group on later hops (**Stay grouped after a hop**).
- **Settings are per character.** Each character keeps its own settings for every part, and a new character starts with the settings of the one you played last, so nothing resets when you update. Right-click the Void hub icon by your minimap and pick **Copy settings from...** to take another character's settings. Window positions, your spots, earnings, recipes, crafting goals and learned treasure spots stay shared by all your characters. Layers' settings are behind the gear in its window's title bar.
- The yellow dots from Find Minerals and Find Herbs are drawn by the game. Addons can't read them on their own: Gathering learns a spot when someone gathers it, or when you point at a dot. The gathering HUD shows those dots anyway, because it uses your real minimap.
- In some zones the minimap can show a dark square right after you turn the HUD off. It redraws round as soon as you move.
- Sharing reaches players on your realm group who are online and running Gathering.
- Your spots are saved per account and kept between sessions.
- The game only shows a rare or treasure to addons when you're fairly close, so a spot appears once you or another Treasures player passes by.
- Sharing reaches players on your realm group who are online and running Treasures.
- Learned spots are saved per account; looted treasures are tracked per character.

---

## Compatibility

- **WoW Midnight** 12.1.5 (Season 2)
- **WoW Forever**
- Standalone — nothing else to install

---

## Credits

- **WoW Forever rares, treasure chests, supplies and their spawn spots** come from VoidDB. **VoidDB**, the game data the Void addons ship, is built from Blizzard's game data, finds shared by Void players, and open data: NorgannonDB by Maro, QuestieDB, pfQuest by Shagu, DungeonJournal by Exehn and CMaNGOS classic-db (GPL-3.0; pfQuest MIT). Full credits and licences: NOTICE.txt in the addon folder. Thank you to all of them.
- **Camp items and their buffs** come from [Campfire Tooltips: Forever](https://www.curseforge.com/wow/addons/campfire-tooltips) by GideonWhitlock (GPL-3.0-or-later, [source](https://github.com/GideonWhitlock/wow-forever-addons)). Thank you.

*Part of the Void addon family by Vede · GPL-3.0 licensed · [Source & bug reports](https://github.com/bughatti/voidlayer) · [All Void addons](https://www.curseforge.com/members/bughatti/projects) · free M+ & raid player lookups at [voidscout.io](https://voidscout.io) · more at [tinkerline.io](https://tinkerline.io/addons/voidlayer/) · [Discord](https://discord.gg/7ZHmx7zMDh)*
