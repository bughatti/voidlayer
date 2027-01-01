# VoidLayer Changelog

## 0.8.0 — 2027-01-01

- **One look everywhere:** the layer window and pill, the gathering settings, earnings bar and goals, the camp box and fire alert have the same rounded navy Void look now.

## 0.7.4 — 2027-01-01

- **Fresh treasure and gathering spots** from what Void players found, Alliance players' finds included.
- Void hub: quest settings and Legacy say VoidMap now.

## 0.7.3 — 2026-12-31

- Retail: the way to a rare or treasure on another continent starts at the right portal or boat, never the other faction's.
- **Void hub laid out by the six groupings:** Questing and travel, Layers and gathering, Bags gold and professions, Combat, PvP, Groups and raids. Each opens on its main addon, and Shift + right-click on the hub button lists the main addons with what each one includes.

## 0.7.2 — 2026-12-31

- **Player data wins:** where Void players saw something themselves (you, or 2+ players agreeing), that now beats the open game data we ship to fill the gaps.
- **Rares and treasures:** the spots players saw (a third of WoW Forever's rares now) ship instead of the open data's, with respawn times where 2+ players agree.
- On the map, a rare spot 2+ players confirmed replaces the open data's pin; kill and respawn times are shared for every rare players know, not only the shipped ones.
- Fresh gathering spots and treasure chests from the newest data.

## 0.7.1 — 2026-12-30

- **Help layer hopping only while you're AFK:** a new switch right under Help Void layer hopping, for players who only want to help while away (WoW Forever). Also in VoidLayer's gear menu.
- Gathering no longer has an icon of its own beside VoidLayer's: it opens from VoidLayer's row in the Void minimap panel, and its earnings box is a switch there.
- The Void minimap row is named after the parts that run ("Layers, gathering & treasures"; "Gathering & treasures" on WoW Midnight).
- Where to turn layer helping off now points to the Void minimap button when the Layers part is off.

## 0.7.0 — 2026-12-30

- **One addon now: VoidLayer brings together layer hopping, gathering (was VoidGather) and treasures & camps (was VoidSweep).** Your node spots, earnings, goals, treasure finds and settings move over by themselves the first time VoidLayer loads. Updating VoidGather or VoidSweep in the CurseForge app installs VoidLayer for you.
- **Parts:** Layers (WoW Forever), Gathering, Treasures & camps, each with a checkbox (Void minimap button: VoidLayer, Parts..., or the map button's menu). A part you turn off runs nothing at all. If you used the old addons, the same parts stay on; a fresh install starts with every part off and says where to turn them on.
- **VoidLayer now runs on WoW Midnight too** (Gathering and Treasures; Layers stays WoW Forever only).
- **One map button:** the treasures menu has a Gathering section (world-map dots, each kind, its settings) and Parts...
- VoidLayer is GPL-3.0 now (the treasure data it ships is GPL-3.0; credits in NOTICE.txt).
- Fixed: the "No player named ... is currently playing" line at login on WoW Forever is hidden again.

## 0.6.24 — 2026-12-28

- **Resize any Void box: hold Ctrl + Alt and roll the mouse wheel over it.** It grows or shrinks around its middle, keeps its size and its spot after a reload, and comes back to the same place when you shrink it again next to the edge of the screen. The plain mouse wheel stays the camera's.
- Boxes that resize: the layer box and the Players online box.
- Thin borders and rounded edges no longer get cut off or vanish at some screen sizes.
- **The VoidHub window and its add-on list resize the same way.**

## 0.6.23 — 2026-12-26
- **WoW Forever: the Void network now keeps its trusted keepers up to date by itself.** Players who have shared confirmed data for a month become keepers, and keepers who stop playing drop out, so finding a helper on another layer keeps working as the network grows. Contributions are only recorded on each player's own PC.
- **WoW Forever: zone keepers now work for the Alliance too.**

## 0.6.22 — 2026-12-26
- **WoW Forever: everything you share now also travels over the Void swarm,** not only the shared channel: herb, ore and skinning spots, quest and dungeon finds, rares, layers and the rest. The swarm has no size limit and no channel a griefer can take over, so sharing keeps working as more players join. Each kind of data only goes to players who share that kind (quest data never reaches someone without a quest addon), and a spot still only counts once several different players report it.

## 0.6.21 — 2026-12-26
- **WoW Forever: finding a Void player on another layer works much better.** Fresh layer, Refresh and Hop now ask the zone's *keepers*: a few long-time Void players who know which Void players are on which layer in each zone. Until now the question reached about 50 random Void players wherever they were, so a helper standing right next to you in Orgrimmar was often never asked. If no keeper answers, it asks around the old way, as before.
- A helper whose hop sent you back to your old layer when you left the group isn't asked again for an hour, so the next hop tries someone else.
- "Stay grouped after a hop" only applies when you tick it yourself. An older version could switch it on by itself after one hop that went wrong, and then kept you in every hop group for up to 15 minutes.
- **The next Void network now runs for everyone,** beside the current one: a few short whispers a minute, never in fights, dungeons, raids or battlegrounds.
- If you've shared a lot with other Void players for a month, your addon may also help as a zone keeper. A chat line tells you when it starts; turn off "Help others change layer" to stop.

## 0.6.20 — 2026-12-26
- **The Void look.** The window is deep navy and rounded, with a thin icy-blue rim and a soft glow; the buttons are rounded pills, Fresh layer filled gold as the main action; a small x closes it.
- **The small box.** The - beside the gear shrinks VoidLayer to a small pill: your layer and the Void swirl. Click the swirl to hop (Fresh layer; Move group in a party; Cancel while one is under way). A line under it says what the hop is doing and how it ended ("Now on Layer 418", "Nobody here can bring you over right now"), and the swirl shows the time left until the next hop. Hover for what the big box says, right-click for Group hop, Refresh and the big box; + brings the big box back. Big or small is kept per character.
- WoW Forever: after a /reload the Void online count no longer drops to just your hourly channel for a minute or two: the lobby is read again right away and its last count is shown until then.
- Under the hood: groundwork for the next version of the Void network (switched off for now: nothing changes for you).

## 0.6.19 — 2026-12-24
- WoW Forever: while you hold a random hourly channel, the Players online count also counts the players in your half's usual channel, so it shows the whole network again instead of only you.

## 0.6.18 — 2026-12-24
- WoW Forever, fixed (the random hourly channels from December 31): the known Void player who picks the next hour's channel no longer picks a second one after a /reload in the last minutes of the hour. The channel already picked is kept, also when the reload ends after the hour.
- WoW Forever, fixed: right after logging in, the channel a picker had just made could be dropped because the game hadn't shown its member list yet. It now looks again for a few seconds first.

## 0.6.17 — 2026-12-24
- **WoW Forever: the Void sharing network gets much harder to grief.** From December 31 each hour's channel gets a random name, picked by a known Void player who joins it first (so they own it and nobody can ban others there), and the name is passed to every Void player over hidden whispers. Until now anyone could work out the channel names from the public code, sit in them ahead of time and keep players out. Until the 31st nothing changes. After it, older versions stay on the old channels and share with fewer players: update every Void addon.
- A channel name sent by players the addon doesn't know yet is checked before you stay (is its owner a known Void player?), and players who send fake names are ignored for the rest of the hour. Bursts of fake whispers can't pile up or make you hop channels.
- Fixed: on WoW Forever the network read only your first name. It now uses your first name and surname, the way other players see you.

## 0.6.16 — 2026-12-23
- **WoW Forever: the Void sharing network is now two halves.** The shared channel had grown to about 240 players, and the game started turning late joiners away ("blocked" right after logging in, or after the network moved channels). Each player now uses one of two channels, picked from their name, and the two halves tell each other how many are on the other side and who, so the Players online count still covers everyone and shared data still crosses over. Older versions all stay in the first half: update every Void addon.
- **WoW Forever, fixed: kept out of the channel for the rest of the hour.** When the channel won't let you in, the addon now tries again every 5 minutes, and a /reload tries again straight away. The status line no longer says you were banned: the game only says "not allowed", and a full channel is the likely reason.

## 0.6.15 — 2026-12-23
- **WoW Forever, fixed: "Layer helpers" showed 0.** Since the 12-22 update the Players online box and the layer window only counted players heard from since you logged in. They now count the Void players on the shared channel (every one of them can help you hop), less those who turned Help others off.
- **WoW Forever: when the Void sharing channel won't let you in,** the addon asks Void players who are inside. If they are, it stops knocking for the rest of the hour (every try leaves a dead channel entry until you log out), keeps sharing with the players it has heard from, and tries the next hour's channel. The status line says the channel "keeps you out (it may be full, or you were banned)".
- Fewer hidden whispers to players who have logged off: Void players heard from in the last few minutes are asked first, and a player who turned out to be offline is left alone for an hour (was 30 minutes).

## 0.6.14 — 2026-12-22
- **WoW Forever, fixed: Void sharing stuck on "blocked".** Each Void addon also kept its own old channel, and channels the game refused stayed in your list, until every chat channel slot the game allows was full and no channel could be joined. Void addons now use one channel only, leave the old ones and clean up after themselves. Versions before this one only reach each other: update all your Void addons.
- The Void addons panel matches VoidBars 2.0.2 ("Bars & combat" with its parts listed under it).
- Per-character settings are saved for a character new to the addon too.

## 0.6.13 — 2026-12-20
- The Void window shows the server time and your local time on its start page.
- **WoW Forever, fixed: "You aren't in a party." after a layer hop, from other addons too.** When the hop's helper leaves, the game still counts you as "in a group" of one for a while, and any addon that talks to the party then (DBM does) got that line back in chat. While nobody else is in your group it is now hidden; in a real group it still shows.

## 0.6.12 — 2026-12-14
- **WoW Forever, fixed: a "blocked action" error from VoidNet during fights.** When the game turned you away from the Void sharing channel and the retry landed in a fight, the addon tried to leave the channel mid-combat, which the game blocks (BugSack showed `LeaveChannelByName`). It now waits until the fight is over, then rejoins.

## 0.6.11 — 2026-12-12
- **WoW Forever, fixed: a stray "You aren't in a party." in chat.** When a layer hop didn't go through (you accepted the helper's invite but the group never formed), VoidLayer still tried to leave the group as it moved on, and the game answered "You aren't in a party." at what looked like random moments. Now it only leaves a group you're really in. The fix reaches every Void addon you run.
- **WoW Forever, fixed: the players box could say "rejoining..." for minutes after you were back in.** When the game turns you away from the Void sharing channel for a moment (it does that after some loading screens), VoidNet tries again and gets back in, but the box only showed your numbers again at its next 5-minute check. Now it reads the channel as soon as you're back in, so the numbers return within seconds.

## 0.6.10 — 2026-12-09

- **WoW Forever, fixed: Void addons no longer take your low chat channel numbers.** The Void sharing channels used to be joined before the game's own, so General or Trade had a different number for you than for everyone else (ask a guildie "what number is General?" and yours didn't match). Now the Void channels are moved behind the game's channels and any you joined yourself, keeping their order, so /1, /2 and the rest match everyone else's. It happens by itself a few seconds after you log in, never in combat or in a battleground.

## 0.6.9 — 2026-12-08

- **WoW Forever, fixed: Void sharing no longer shows "blocked" after a loading screen.** Right after a loading screen (entering a dungeon, a battleground, a /reload) the game can turn you away from the sharing channel for a moment. VoidNet read that as a ban and used up every backup channel in seconds, so sharing stayed "blocked" for up to an hour. Now it tries the same channel again (after 20, 40 and 80 seconds) and only moves on if it keeps being refused; a real ban or a changed password still moves on at once. While it tries again, the Players online box says "rejoining..." instead of "blocked".

## 0.6.8 — 2026-12-07

- **WoW Forever: hijackers of the sharing channel are kept out, without hurting innocent players.** Only an act the game itself names (someone kicking or banning a player, or changing the channel password) can mark a player as a hijacker, and only after they were asked and never answered as a Void player over about half an hour; a Void player heard from in the last hour is never marked. Such a mark is shared with other Void players (it counts once 3 of them saw it), and a Void player who owns the channel bans marked hijackers from it. What is only suspected (someone handed moderator powers by hand, a refusal right after someone gained power) stays on your client: that player just isn't handed the channel.
- **WoW Forever, fixed: sharing no longer gets stuck on "blocked".** When VoidNet moved to a backup channel, it joined the new channel before the game had let go of the old one; the game refused that join, it was read as a ban, and every backup of the hour went in seconds: the players box said "blocked" until a /reload. It now leaves first and joins once the old channel is gone, and tries a refused join once more before it counts. When every backup refuses you (someone can take them over, since the names come from public code), it falls back to one of the hour's channels that still lets you in and stays there, instead of showing "blocked" for the rest of the hour; only if all four refuse you does it show "blocked", and it tries again every 5 minutes. A channel owner who doesn't answer now gets 5 checks a minute apart (was 3, 30 seconds apart) before everyone moves, so a Void player busy in a long boss fight isn't taken for a hijacker.

## 0.6.7 — 2026-12-05

- **VoidHub window, calendar pages (with VoidCalendar):** with "My time" on, events sit on their date in your time (a 12 AM raid showed a day late). The month view's "+N more" no longer hides under the third event. The Start page's next event shows its time, skips events that already started, and says "Running now" for holidays under way.

## 0.6.6 — 2026-12-03

- **VoidHub window:** VoidDungeon is listed as part of VoidMap now (it moved into VoidMap 0.4.0).
- **VoidHub window:** the PvP rank page marks your next rank on its bar; with VoidHonor installed, its voidscout.io sharing switches show there too.

## 0.6.5 — 2026-12-01

- **VoidHub window:** a new VoidLayer picture on its page (the layer box in Orgrimmar, with other layers and their Hop buttons). The PvP rank page marks your next rank on the bar: a white line at its Rank Points with the rank's name above it.

## 0.6.4 — 2026-11-30

- **VoidHub window (WoW Forever): no more redrawing over and over.** Its pages redraw only when something they're waiting for arrives. The Quest Book page used to redraw whenever any item loaded anywhere in the game (tooltips, the Auction House), and the gear upgrade pages could redraw every second with a short pause.

## 0.6.3 — 2026-11-29

- **VoidHub window, Start page:** the weather where you are, next to your zone, with an animated sky behind your name: rain, snow, a sandstorm, the sun by day, or the moon and stars on a clear night.
- **VoidHub window:** new pictures for VoidHonor (the battleground box with its capture timers) and VoidChat (the Trade board) on the pages of Void addons you don't have yet.

## 0.6.2 — 2026-11-26

- **Fixed: Void players losing each other every hour (WoW Forever).** On the hour, every player's addon checked the new hour's shared channel at once. With 200+ players the channel's owner couldn't answer them all in time, so most addons gave up on it and moved to backup channels: within minutes everyone was spread over 4 channels, sharing only with a slice of the others, and the players box dropped (230 to 65 on the Alliance side). Now a few players check right away and the rest later, spread out, so everyone stays together. A channel taken over by someone else is still left within minutes. Also: the players box shows the right count a minute after the hour instead of five, and a channel's owner is no longer missed in channels of 300+ players.

## 0.6.1 — 2026-11-25

- **Move group:** in a party, Fresh layer becomes Move group: one click takes the whole party to a fresh layer. Anyone in the party can start it; the others are invited over once you're there. Party members without VoidLayer get a whisper and a plain invite.
- **VoidHub window (WoW Forever):** right-click the VoidHub minimap button (or type /vhub) for every Void addon in one window: quests, layers, gear, gold, professions, combat, dungeons and more, each drawn from its own addon, with a Start page for what to do right now. Addons you don't have show a screenshot and how to get them. Shift + right-click opens Copy settings from another character. It comes inside every Void addon: nothing extra to install.

## 0.6.0 — 2026-11-24

- **Works again after the game's November 20 update (WoW Forever).** The update gave every NPC a number of its own, so reading the layer off the NPCs around you stopped working: the layer shown kept jumping. VoidLayer now names your layer itself and lets the game keep the name right: a world refresh or a hop gives you a new name, Void players who turn out to be on one layer (they see each other, or group up) take one name, and a hop gives you your helper's name. No more "target any NPC".
- **No wasted hops:** a group invite tells the game whether the inviter is on your layer. When a helper is on your layer already, the invite is turned down at once and the next helper is asked.
- **Group hop** asks the game whether your leader is on your layer, instead of comparing numbers.
- Your layer's name survives a /reload.

## 0.5.2 — 2026-11-21

- **The window only offers layers you can get to.** A layer is listed while a Void player there can bring you over. Someone who answers busy (in a group, in combat, just helped someone) or doesn't answer drops out until they say they can again, so Hop no longer fails one layer after another.
- **A smaller window:** at most 4 layers and 3 rares. A rare on a layer you can reach shows in that layer's row by name; **Rares on your layer** lists the ones you can walk to.
- **"Hop there?"** for a rare on another layer only asks when someone there can bring you over.

## 0.5.1 — 2026-11-17

- **Layer helping finds players faster (WoW Forever).** A layer question now reaches the Void players it asks in about a second instead of eleven, so Refresh and hops see the other layers right away. Same message rate over time, well under the game's limit.

## 0.5.0 — 2026-11-17

- **VoidNet: one hidden channel for every Void addon (WoW Forever).** VoidLayer, VoidSweep, VoidQuest, VoidGather, VoidBounty and VoidDungeon now share ONE channel instead of one each. The Void players box shows **VoidNet** (every Void addon player online, each counted once) with **Layer helpers** under it. Players on an older version are still reached through the old channel, which goes away 30 days after the last of them updates.
- **Harder to grief:** the channel name changes every hour, with backups. If someone takes the channel over, bans or kicks Void players, or changes its password, every Void addon moves to the backup and ignores that player for 24 hours (a report from others counts only when 3 different Void players saw it). Nothing is shown as a list of names.
- **Help others change layer** is one switch for every Void addon: the hub's **Help Void layer hopping**, or this window's gear. Flip it anywhere and it changes everywhere.
- **Hosting from a Group Finder listing:** list a "Layer swap" group and players without Void addons can whisper you for a hop. You stay in your listed group (the listing follows it) and anyone who stays longer than a minute gets a Remove button.
- **Zero clicks for the invite you asked for**, the role pop-up closes itself, and a small hop journal counts your hops.
- **Void windows open in front** of other windows and come forward when you click them; only one first-time pop-up shows at a time.

## 0.4.1 — 2026-11-15

- **A Hop nobody could do now says why:** how many Void players on that layer were asked, and for each, whether they were in a group or fighting, had moved off that layer, had helping others turned off, or didn't answer. A player who moved off is no longer offered for that layer.

## 0.4.0 — 2026-11-15

- **Group hop** replaces "Hop to any": in a party or a raid led by someone else, one click puts you on your group's layer (you leave and get re-invited; automatic when the leader runs VoidLayer, else the leader gets a whisper). Greyed out when you're solo or the leader, with the reason on hover.
- **Fresh layer** now also does what "Hop to any" did: it picks the layer where the mobs around you are most likely up, and when nobody reported anything, any layer a Void player can bring you to.

## 0.3.1 — 2026-11-14

- **In a group but on another layer than the leader?** VoidLayer notices (exactly, when the leader runs VoidLayer too; otherwise when the leader is right next to you but you can't see them), says so in chat and shows a **Rejoin** button. One click leaves the group and gets you re-invited, which puts you on the leader's layer: automatic with VoidLayer on the leader, otherwise the leader gets a whisper asking for the invite. Only you leave; never in combat or inside dungeons.
- **The quietest layer.** Next to "Players seen" the window now says which layer of your zone is quietest: Void players on other layers send how many players they've seen there, and the layer with the fewest wins (or "yours", when yours is). Each layer in the list shows its count too. Only layers with a Void player on them can be compared.
- **A tighter window:** the four settings moved behind the gear in the title bar, the three buttons share one row, the rares section only shows when there are rares, and the online count sits in the "Other layers" header.

## 0.3.0 — 2026-11-14

- **Fixed: two players on the same layer could see different layer names.** Tested with two players side by side on one layer: only the first number in the game's id is the layer; the second one counts up separately for every player. Layers are now named by that first number ("Layer 6832"), so everyone on a layer sees the same name, and hops, rares, zone links and the layer count all go by it. Older VoidLayer and VoidSweep versions still work with this one.
- **Fresh camp: farm the same spot on another layer.** A hop doesn't move you: the world around you becomes the other layer's copy. So when a pack dies around you (five mobs close together), VoidLayer notes the spot as cleared on your layer and tells the VoidLayer players in your zone (when, on a rough grid; never anyone's position). **Fresh layer here** in the window hops you to the layer where nobody reported clearing your spot, or reported it longest ago; a layer you cleared it on yourself in the last 10 minutes is skipped. Other layers in the window show "spot cleared 4m ago". Clear a camp and a Void player on such a layer can bring you over: "Hop there?" after the fight, one click.
- **Fixed: a player's companion pet could flip your layer** for a moment (its id points at another server). Pets are never read now.

## 0.2.0 — 2026-11-14

- **Layer names are the same for everyone.** A layer is named by its own number ("Layer 98"), so you and a guildie on one layer see the same name. They used to be letters in the order you met them, so the same layer could be "B" for you and "G" for your guildie.
- **World refresh: a new layer, solo.** When the game says "The world around you will refresh in 9 Minutes", VoidLayer counts it down under the minimap and in the window, and warns you in chat (louder if you just hopped, because that hop won't hold). **New layer now** in the window does it right away, with no group or helper needed.
- **Fixed: after a world refresh your layer kept showing the old one** for up to 3 minutes. It now reads the new one straight away.
- **Players seen on this layer:** how many players you've seen on your layer in the last 15 minutes, and how many are the other faction. You only see players on your own layer, so they're all on it. It's a minimum: the game gives addons no full count.
- **Your layer, zone to zone.** Each zone gives you its own layer number, and the game remembers yours. When you cross a zone line on your own, VoidLayer remembers your numbers: "Same layer as The Barrens 88", and a rare up next door on your number there says "walk over, no hop needed". Other players' crossings show in grey, since theirs may not be yours.
- **How many layers a zone has:** how many layers VoidLayer players have seen in your zone in the last 30 minutes.

## 0.1.6 — 2026-11-12

- **Fixed: a side of a box could be missing**, e.g. the right line of the recipes box and its buttons when the game window is an odd number of pixels wide. Every Void box now always shows all four border lines.

## 0.1.5 — 2026-11-12

- **The layer label stays where you put it**, even after a restart (it could jump back).
- **The players-here box:** its tooltip no longer covers the box while you drag it, and it opens above or below the box depending on where the box sits on screen.
- **Void hub button:** left-click opens one panel with all your Void addons by name, grouped, each with its own on/off switches (it replaces the ring of icons), with a background slider. The hub's info window now stays where you put it.

## 0.1.4

- **One network per faction.** Layer hops need a group invite, and groups can't cross factions, so players of the other faction on the old shared channel could never bring you over (and were counted as online). Horde and Alliance now each have their own channel. New `/vl net` checks that messages get through and shows bounced whispers. Older versions stay on the old channel: please update.

## 0.1.3

- **After a hop, the player who brought you over is listed on the layer you landed on,** not the one they reported earlier.
- **Says why a hop can't happen.** When the Void players on another layer can't bring anyone over right now (in a group, in combat, or with helping turned off), the layer reads **busy** and Hop says so, instead of "no Void player" while the window counts one there.

## 0.1.2

- **Hops finish properly.** The first real hop worked (joining the group moved you to the new layer within seconds), but VoidLayer waited for the exact layer the other player had reported earlier, so it never said "you're on Layer B now" and never left the group. Now any move off your layer while you're in their group counts as the hop, and wherever you land is recorded as their layer.
- **You're never left in the hop group:** VoidLayer leaves the two-person group it joined for the hop even when the other player's name shows differently, and only that group, never one you join yourself afterwards.

## 0.1.1

- **Nothing about other players is saved any more:** the short list of players who had just logged off (it kept the online count right after a reload) now lasts only for your session.
- "Hop to any layer" with nobody to bring you over now says "on another layer", not "on that layer".

## 0.1.0

- First release, for WoW Forever.
- **Your layer under the minimap** ("Layer A"); click it for the window.
- **Hop with one click:** to any other layer in your zone, or to the one a rare is on. A Void player there sends you a quick group invite, VoidLayer checks you moved and leaves the group. One hop every 5 minutes.
- **Rares on other layers:** Void players share the rares they see, with the layer, health and when it died. One on another layer of your zone asks "Hop there?".
- **Everyone helps:** every VoidLayer player can bring others over (only while solo, out of combat and outside dungeons, at most once every 2 minutes); one switch turns it off.
- **Its own network:** a hidden channel with a daily password. VoidSweep players share it. The Void **Players online** box shows how many are on it.
