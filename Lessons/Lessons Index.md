---
tags: [lessons, index, moc]
---
# Lessons Index

Every mistake we made building [[DigPower]] and [[HarvestHex]], each turned into a rule. The
lessons are sorted by topic, one entry each: **Symptom** (what we saw), **Cause**, **Rule** (with
a link to the page where the rule lives) and **Example** (the game and the date).

How to use it:
- Before a milestone, skim the topic pages for the area you're about to build.
- The rule itself is stated once, on its canonical page (the link in each entry). A lesson page
  only tells the story behind it.
- Generic Roblox, Studio and Lune traps with a one-line fix live on [[Roblox Gotchas]].
- The old dated table is kept as [[Lessons Log (chronological)]] (no longer updated).

Adding a lesson: put it on the matching topic page under the right section, in the same four
lines, then add its line here. If the rule is new, write it on its canonical page first and link
there. Owner taste goes in [[Owner Preferences]]; a fact about one game goes in its case study.

## [[Agent and Workflow Lessons]]

**Parallel agents**
- [[Agent and Workflow Lessons#A milestone built one feature at a time|A milestone built one feature at a time]]
- [[Agent and Workflow Lessons#Cold subagents re-read the repo|Cold subagents re-read the repo]]
- [[Agent and Workflow Lessons#A shared base keeps 8 branches merge-clean|A shared base keeps 8 branches merge-clean]]
- [[Agent and Workflow Lessons#The whole fan-out hit the usage limit at once|The whole fan-out hit the usage limit at once]]
- [[Agent and Workflow Lessons#Two agents picked the same hotkey|Two agents picked the same hotkey]]
- [[Agent and Workflow Lessons#Worktree agents started from a stale branch|Worktree agents started from a stale branch]]
- [[Agent and Workflow Lessons#A headless orchestrator quit with agents running|A headless orchestrator quit with agents running]]
- [[Agent and Workflow Lessons#Worktree isolation failed outside a git repo|Worktree isolation failed outside a git repo]]
- [[Agent and Workflow Lessons#A worktree agent landed in the wrong repo|A worktree agent landed in the wrong repo]]
- [[Agent and Workflow Lessons#Worktrees broke on files the scaffold left untracked|Worktrees broke on files the scaffold left untracked]]
- [[Agent and Workflow Lessons#Scripted edits wrote CRLF files on Windows|Scripted edits wrote CRLF files on Windows]]
- [[Agent and Workflow Lessons#Two parallel builders wrote the same shared helper|Two parallel builders wrote the same shared helper]]
- [[Agent and Workflow Lessons#A merged builder's raycast found the other builder's roof|A merged builder's raycast found the other builder's roof]]
- [[Agent and Workflow Lessons#A scripted merge fix dropped shared lines|A scripted merge fix dropped shared lines]]
- [[Agent and Workflow Lessons#Near the usage limit|Near the usage limit]]

**Git and files**
- [[Agent and Workflow Lessons#Committing with -a published a private file|Committing with -a published a private file]]
- [[Agent and Workflow Lessons#Removing a worktree emptied the main Packages folder|Removing a worktree emptied the main Packages folder]]

**Studio and machines**
- [[Agent and Workflow Lessons#Using the owner's Studio|Using the owner's Studio]]
- [[Agent and Workflow Lessons#Taking the owner's gate build for your own|Taking the owner's gate build for your own]]
- [[Agent and Workflow Lessons#Too many Studios ran out of RAM|Too many Studios ran out of RAM]]
- [[Agent and Workflow Lessons#Proving the agents run|Proving the agents run]]

**Working with the owner**
- [[Agent and Workflow Lessons#The owner read test bots as bot players|The owner read test bots as bot players]]
- [[Agent and Workflow Lessons#A reported bug the owner couldn't find|A reported bug the owner couldn't find]]
- [[Agent and Workflow Lessons#QA notes the owner couldn't read|QA notes the owner couldn't read]]
- [[Agent and Workflow Lessons#Long runs and queued work with no status|Long runs and queued work with no status]]
- [[Agent and Workflow Lessons#Answering from memory|Answering from memory]]
- [[Agent and Workflow Lessons#Asking for paths already approved|Asking for paths already approved]]
- [[Agent and Workflow Lessons#A game took 55 owner prompts|A game took 55 owner prompts]]
- [[Agent and Workflow Lessons#A regression theorised instead of bisected|A regression theorised instead of bisected]]
- [[Agent and Workflow Lessons#A brief stated a game rule from memory|A brief stated a game rule from memory]]

## [[Studio and Tooling Lessons]]

**Generic Roblox, Studio and Lune traps**
- 15 one-line API and tool traps, listed on the page and stated on [[Roblox Gotchas]] (newest: `task.cancel` on the running thread)

**Testing in Studio**
- [[Studio and Tooling Lessons#A white world in every screenshot|A white world in every screenshot]]
- [[Studio and Tooling Lessons#ffmpeg can't film a background Studio; video_capture can (30 s at most)|ffmpeg can't film a background Studio; video_capture can]]
- [[Studio and Tooling Lessons#The AI playtester's dead buttons|The AI playtester's dead buttons]]
- [[Studio and Tooling Lessons#A test walk that cut nothing|A test walk that cut nothing]]
- [[Studio and Tooling Lessons#Studio restarts are slow|Studio restarts are slow]]
- [[Studio and Tooling Lessons#A tool flag that did nothing|A tool flag that did nothing]]
- [[Studio and Tooling Lessons#A long string cut off after a rename|A long string cut off after a rename]]
- [[Studio and Tooling Lessons#Smooth in Studio, stutter in the real client|Smooth in Studio, stutter in the real client]]

**Phones and performance**
- [[Studio and Tooling Lessons#Rocks became balls on phones|Rocks became balls on phones]]
- [[Studio and Tooling Lessons#The first hit froze the phone|The first hit froze the phone]]
- [[Studio and Tooling Lessons#A loading screen held live players 10-15 s|A loading screen held live players 10-15 s]]
- [[Studio and Tooling Lessons#A crowd of foes cost 31 ms a frame|A crowd of foes cost 31 ms a frame]]
- [[Studio and Tooling Lessons#Wide trailer shots ran out of parts|Wide trailer shots ran out of parts]]

**Assets**
- [[Studio and Tooling Lessons#glTF came in rotated and dark|glTF came in rotated and dark]]
- [[Studio and Tooling Lessons#Owner-uploaded music stayed silent|Owner-uploaded music stayed silent]]
- [[Studio and Tooling Lessons#A live patch through execute_luau didn't change the game|A live patch through execute_luau didn't change the game]]
- [[Studio and Tooling Lessons#Studio QA forks ran out of turns with Studio open|Studio QA forks ran out of turns with Studio open]]
- [[Studio and Tooling Lessons#A failed script still got committed|A failed script still got committed]]
- [[Studio and Tooling Lessons#Publishing a place said "Server is busy"|Publishing a place said "Server is busy"]]

## [[Design and Balance Lessons]]

**Pacing and balance**
- [[Design and Balance Lessons#The prototype's numbers ended the game in 30 minutes|The prototype's numbers ended the game in 30 minutes]]
- [[Design and Balance Lessons#A prototype maxed every weapon by 10:00|A prototype maxed every weapon by 10:00]]
- [[Design and Balance Lessons#One seed is not a result|One seed is not a result]]
- [[Design and Balance Lessons#Harder curves made runs longer|Harder curves made runs longer]]
- [[Design and Balance Lessons#The bot's power spike wasn't the one players kept|The bot's power spike wasn't the one players kept]]
- [[Design and Balance Lessons#The bots got the first bot in 3 minutes; a real player took 13|The bots got the first bot in 3 minutes; a real player took 13]]
- [[Design and Balance Lessons#A jarring step in a cost ladder|A jarring step in a cost ladder]]
- [[Design and Balance Lessons#A higher tier paid less|A higher tier paid less]]
- [[Design and Balance Lessons#A spike's tuning number replaced the prototype's|A spike's tuning number replaced the prototype's]]
- [[Design and Balance Lessons#A short mode with no evolutions|A short mode with no evolutions]]
- [[Design and Balance Lessons#A dug-out pit stranded the bot|A dug-out pit stranded the bot]]

**Genre design**
- [[Design and Balance Lessons#Bots passed, the loop wasn't fun|Bots passed, the loop wasn't fun]]
- [[Design and Balance Lessons#Six weapons made every run the same|Six weapons made every run the same]]
- [[Design and Balance Lessons#The boss nobody saw|The boss nobody saw]]
- [[Design and Balance Lessons#Nine in ten players skipped the first rebirth|Nine in ten players skipped the first rebirth]]
- [[Design and Balance Lessons#An upgrade that wasn't fun|An upgrade that wasn't fun]]
- [[Design and Balance Lessons#The nearest prop scored nothing|The nearest prop scored nothing]]
- [[Design and Balance Lessons#A locked base could be robbed from inside|A locked base could be robbed from inside]]
- [[Design and Balance Lessons#Two friends farmed the bounty|Two friends farmed the bounty]]
- [[Design and Balance Lessons#The guaranteed first egg was off the path|The guaranteed first egg was off the path]]
- [[Design and Balance Lessons#Taking away auto-facing cost first-timers a star|Taking away auto-facing cost first-timers a star]]

**World and look**
- [[Design and Balance Lessons#The camera collapsed in a narrow room|The camera collapsed in a narrow room]]
- [[Design and Balance Lessons#Rocks that seemed not to respawn|Rocks that seemed not to respawn]]
- [[Design and Balance Lessons#A field that read empty|A field that read empty]]
- [[Design and Balance Lessons#Flicker on flat ground, twice|Flicker on flat ground, twice]]
- [[Design and Balance Lessons#World labels on top of each other|World labels on top of each other]]
- [[Design and Balance Lessons#The machine sound slowed as power grew|The machine sound slowed as power grew]]
- [[Design and Balance Lessons#Plot rims flickered on the ground|Plot rims flickered on the ground]]
- [[Design and Balance Lessons#Two stands built as one model|Two stands built as one model]]
- [[Design and Balance Lessons#Old primitives on display models|Old primitives on display models]]
- [[Design and Balance Lessons#Three egg tiers in one menu|Three egg tiers in one menu]]

**UI**
- [[Design and Balance Lessons#Icons in three styles, then emoji|Icons in three styles, then emoji]]
- [[Design and Balance Lessons#Eight of the owner's screenshots studied|Eight of the owner's screenshots studied]]
- [[Design and Balance Lessons#Panels missing their stroke|Panels missing their stroke]]
- [[Design and Balance Lessons#Pop-ups that overlapped, then sat too far apart|Pop-ups that overlapped, then sat too far apart]]
- [[Design and Balance Lessons#Nobody knew what the gems were|Nobody knew what the gems were]]
- [[Design and Balance Lessons#A naive player recruited nothing in 15 minutes|A naive player recruited nothing in 15 minutes]]
- [[Design and Balance Lessons#A button that seemed dead|A button that seemed dead]]
- [[Design and Balance Lessons#Lost on a big map|Lost on a big map]]
- [[Design and Balance Lessons#A naked hub and an unclear toggle|A naked hub and an unclear toggle]]
- [[Design and Balance Lessons#Hotkeys on the side menu|Hotkeys on the side menu]]
- [[Design and Balance Lessons#A progress bar that never moved|A progress bar that never moved]]
- [[Design and Balance Lessons#Hunting for the close button|Hunting for the close button]]
- [[Design and Balance Lessons#Clicks landed on the wrong upgrade|Clicks landed on the wrong upgrade]]
- [[Design and Balance Lessons#Rewards that hid themselves|Rewards that hid themselves]]
- [[Design and Balance Lessons#A locked thing that looked usable|A locked thing that looked usable]]
- [[Design and Balance Lessons#Names players didn't get|Names players didn't get]]
- [[Design and Balance Lessons#A timer over the tooltips|A timer over the tooltips]]
- [[Design and Balance Lessons#Holding on nothing did nothing|Holding on nothing did nothing]]
- [[Design and Balance Lessons#Labels sized from afar were giant up close|Labels sized from afar were giant up close]]
- [[Design and Balance Lessons#A timer row showed only as many as fit|A timer row showed only as many as fit]]
- [[Design and Balance Lessons#A reset wiped a big balance without a word|A reset wiped a big balance without a word]]

- [[Design and Balance Lessons#A hiding game abstracted its hiding|A hiding game abstracted its hiding]]
- [[Design and Balance Lessons#A working prototype with no hook|A working prototype with no hook]]
- [[Design and Balance Lessons#A genre label built the wrong game|A genre label built the wrong game]]

## [[Monetization and Policy Lessons]]

**Leaderboards**
- [[Monetization and Policy Lessons#A buyer vanished from Top Spenders|A buyer vanished from Top Spenders]]
- [[Monetization and Policy Lessons#The owner topped Top Spenders|The owner topped Top Spenders]]

**Store logic**
- [[Monetization and Policy Lessons#A paid limit the UI didn't know about|A paid limit the UI didn't know about]]
- [[Monetization and Policy Lessons#A fresh save that owned a pass|A fresh save that owned a pass]]
- [[Monetization and Policy Lessons#A display with no way to buy|A display with no way to buy]]
- [[Monetization and Policy Lessons#An offer clock that would burn early|An offer clock that would burn early]]
- [[Monetization and Policy Lessons#A pop-up that only said Owned|A pop-up that only said Owned]]

**Prices**
- [[Monetization and Policy Lessons#A boost that skipped the game|A boost that skipped the game]]
- [[Monetization and Policy Lessons#A ladder that got dearer per unit|A ladder that got dearer per unit]]
- [[Monetization and Policy Lessons#A popularity tag with no sales data|A popularity tag with no sales data]]
- [[Monetization and Policy Lessons#A limited item nobody would pick|A limited item nobody would pick]]
- [[Monetization and Policy Lessons#The Shop's price and Roblox's price disagreed|The Shop's price and Roblox's price disagreed]]

**Content rating**
- [[Monetization and Policy Lessons#One word made the game Moderate|One word made the game Moderate]]
- [[Monetization and Policy Lessons#A Robux top-up that rolled an egg|A Robux top-up that rolled an egg]]
- [[Monetization and Policy Lessons#The answer file and the sheet disagreed|The answer file and the sheet disagreed]]
- [[Monetization and Policy Lessons#Answers written for a different game|Answers written for a different game]]
- [[Monetization and Policy Lessons#Only the spins checked the paid-random policy|Only the spins checked the paid-random policy]]

## [[Launch and Marketing Lessons]]

**Publishing and the page**
- [[Launch and Marketing Lessons#Renamed after the marketing was made|Renamed after the marketing was made]]
- [[Launch and Marketing Lessons#Publishing made a second universe|Publishing made a second universe]]
- [[Launch and Marketing Lessons#Teleport error 773|Teleport error 773]]
- [[Launch and Marketing Lessons#Ages 16+ after a Minimal rating|Ages 16+ after a Minimal rating]]
- [[Launch and Marketing Lessons#A description with no emoji|A description with no emoji]]
- [[Launch and Marketing Lessons#Thumbnails older than the art|Thumbnails older than the art]]
- [[Launch and Marketing Lessons#Free thumbnails that didn't show the game|Free thumbnails that didn't show the game]]
- [[Launch and Marketing Lessons#The CSV upload stopped at 50|The CSV upload stopped at 50]]

**The trailer**
- [[Launch and Marketing Lessons#The first shot lost its start|The first shot lost its start]]
- [[Launch and Marketing Lessons#Cameras inside the weapons|Cameras inside the weapons]]
- [[Launch and Marketing Lessons#A bare field in the wide shots|A bare field in the wide shots]]
- [[Launch and Marketing Lessons#The clock ran before the shot|The clock ran before the shot]]
- [[Launch and Marketing Lessons#Pets dug the floor out from under the shot|Pets dug the floor out from under the shot]]
- [[Launch and Marketing Lessons#A caption the game couldn't back|A caption the game couldn't back]]
- [[Launch and Marketing Lessons#Recording before the freeze|Recording before the freeze]]
- [[Launch and Marketing Lessons#The upload was too big|The upload was too big]]
- [[Launch and Marketing Lessons#Music the video slot wouldn't take|Music the video slot wouldn't take]]
- [[Launch and Marketing Lessons#Boss shots that filmed the back|Boss shots that filmed the back]]

**Data, ads and the first week**
- [[Launch and Marketing Lessons#The funnel's first step never fired|The funnel's first step never fired]]
- [[Launch and Marketing Lessons#Funnel steps logged out of order faked conversions|Funnel steps logged out of order faked conversions]]
- [[Launch and Marketing Lessons#Cheap players, poor retention|Cheap players, poor retention]]
- [[Launch and Marketing Lessons#A patch after the test cohorts|A patch after the test cohorts]]
- [[Launch and Marketing Lessons#A riddle for kids|A riddle for kids]]
