# Rwanda F1

<img src="logo/rwf1-logo.svg" alt="RwF1 logo" width="320">

A 3D racing game in the browser, inspired by the African Grand Prix planned for Bugesera, Rwanda.

This is an unofficial fan-made game. The track layout is imagined, and the teams, drivers and sponsors are invented.

## Play

Open `index.html` in a modern browser. An internet connection is needed the first time, because Three.js and the fonts load from a CDN.

## Devices

The game fits phones, foldables, tablets, laptops, desktops and ultrawide screens, upright or sideways. On a phone, sideways gives the widest view.

- The race display, menus and buttons change size with the screen and stay clear of notches and rounded corners.
- Phones and tablets start with Low graphics. If a race still runs slowly, the game lowers the picture sharpness, then the graphics setting, by itself.
- On a laptop with a touch screen, touch shows the buttons and a driving key hides them.
- **The full player list on phones and tablets:** position, name, distance and time for every player, and speed where there is room. On a sideways phone it has two columns.
- **The boxes place themselves:** the game measures the free space, so the list, map, times and winners never cover the buttons or the wheel, on either side.
- **Your own screen:** in the menu or the pause window, show all players, only the nearest or none; switch the map, times, winners and messages on or off; and choose small, normal or large boxes. **Pause → Move the boxes** lets you drag them. The game remembers your choices for upright and sideways separately.
- A phone-sized window on a computer also gets the phone layout.
- Once the game is online, you can add it to a phone's home screen and open it like an app. An internet connection is still needed.

## Game modes

- **Live race:** up to ten friends in one race, each on their own device, alone or in two teams
- **Grand Prix:** 3, 5 or 10 laps against nine computer-controlled rivals from different countries
- **Championship:** six races, one in every city, in sun, rain and night, with points saved between visits
- **Time trial:** race the ghost of your best lap; every city keeps its own best time
- **Road tour:** choose a city and drive your F1 car among moto-taxis, bicycles, buses and roadside spectators

## Cities

Choose the city in the menu, or in the room before a live race. Each one has its own circuit, streets, landmarks and hills.

| City | What you see |
| --- | --- |
| Bugesera | Rolling hills, the airport and the great dome |
| Kigali | Glass towers, palm trees and a convention centre that lights up at night |
| Rubavu | The shore of Lake Kivu, boats, a lakeside hotel and a volcano that glows at night |
| Rusizi (Kamembe) | Lake Kivu with its islands, a port, a twin-tower church and steep streets |
| Huye | A long main street, tall araucaria trees, a stadium and a brick university |
| Muhanga | Curving hill roads, a brick church, a bus park, a market and an earth football pitch |

The cities are drawn for the game and inspired by the real places. They are not exact maps.

## Race live with friends

1. Choose **Invite friends**, above **Start** in the menu. You can also find it during a race, on the pause screen and on the results screen. It opens a room for you. (To join with a code, choose **Live race** at the top of the menu.)
2. Send the invite link, or tell your friends the five-character room code.
3. Set the race the way you want it:
   - **Who races:** only invited friends, or friends together with computer drivers. Choose how many computer drivers, up to ten cars in all.
   - **Teams:** everyone for themselves, or two teams. Put all friends in one team against the computer, or split them. You can move any driver to the other team, and choose the number of computer drivers in each team.
   - **Who can join:** anyone with the link, or lock the room when all your friends are in.
   - **Race:** 1 to 20 laps, weather, difficulty, and realistic or light crashes.
4. Everyone writes their name and chooses a country in the room. Cars are painted in the colours of the driver's flag, or you can pick another paint. In a team race, the standings and the name tags above the other cars show each driver's team.
5. You can choose any of 243 countries and territories, with a search box that also knows short names such as USA or UK. Countries are never shared. Each driver, including the computer drivers, races for a different one. If a country is taken, the room gives you a free one.
6. When your friends are ready, start the race.

In a team race, Kigali (blue) meets Bugesera (yellow), and every driver's points count for their team.

- **Chat while you wait.** Under the list of drivers, write to everyone in **Group**, or choose a driver's name (or 💬 in the list) for a private chat. A red number shows new messages. You can mute a driver in their private chat. Messages are plain text, up to 160 letters, and are never saved: they disappear when you leave the room. Private messages are shown only to the two drivers, but they travel through the room owner's game. The words the admin blocks for names become `***` in the chat too.
- **Talk with your voice.** In the room or during a live race, hold **V** or the big yellow **Talk** key on the screen to speak, or press once to keep the microphone open and again to close it. The first time, your browser asks for the microphone. Everyone in the room hears you, their engines get quieter while you speak, and your name shows on their screens. "Hear the others" in the room switches voices off, and muting a driver in the chat mutes their voice too. Nothing is recorded. Your voice travels through the room owner's game, or encrypted through the public relay when a network blocks the direct route. The microphone closes when you leave the room.
- **Friends open the game online.** The game is at https://rwandaf1.vercel.app. If you play from a file or from `localhost`, the invite link still uses that address, so your friends can join you. If the game moves, change `ONLINE` in `index.html`.
- Friends can be on different Wi-Fi or mobile networks. Everyone needs the same version of the game.
- The game first tries a direct connection between the browsers, which is the fastest. The free public [PeerJS](https://peerjs.com) service introduces them, and players can see each other's network address. Only play with people you trust.
- If a network blocks direct connections, the game switches to a backup route by itself. Messages then pass through a free public relay ([HiveMQ](https://www.hivemq.com), or [EMQX](https://www.emqx.com) as a second choice), encrypted with a key made from the room code. Anyone who has the code can read them. This route adds some delay, often a few tenths of a second.
- The backup route needs the game to be opened from an `https` address, or from `localhost`. The relays are shared services with no guarantee, so they can sometimes be slow or down.
- The room owner's browser runs the race. If the owner leaves, the race ends for everyone.
- A very strict school or office network can block the backup route too.
- Garage upgrades are switched off in live races. Everyone can choose a car model, or the room owner can give everyone the same car.

## Car models

Choose a car in the menu or in the live race room. All cars are free to use, and lap times are close, so pick the one that fits how you drive.

| Car | Best at | Weak at |
|---|---|---|
| Ingenzi | Good at everything | Nothing special |
| Inkuba | Strongest engine and highest top speed | Slides more in corners |
| Umurabyo | Corners and braking | Slower on the straights |
| Intare | Strong body, engine and wheels, and tyres that last | Slightly less engine power |
| Ingwe | Turbo and boost last much longer | Breaks sooner |
| Izuba | Electric: fast out of slow corners, quick boost recharge | Lower top speed |

The computer drivers use different-looking cars too, but their speed depends only on the difficulty.

## Controls

| Action | Key |
|---|---|
| Go, brake and reverse | W and S, or ↑ and ↓ |
| Steer left and right | A and D, or ← and → |
| Boost | Space |
| Drift (hold while steering) | Shift or X |
| Turbo | E |
| Fix the engine | F |
| Fix the wheels | G |
| Call a pit stop | T |
| Choose soft, medium or hard tyres | 1, 2, 3 |
| Repair damage on or off | 4 |
| Engine service on or off | 5 |
| Change camera | C |
| Map: whole track or close up | N, or click the map |
| Look back (hold) | B |
| Return to the track | R |
| Hide or show the keys on the screen | H |
| Sound on or off | M |
| Quick messages | 6, 7, 8, 9 |
| Emojis | 0, Y, U, I, O |
| Pause (a live race keeps running) | P or Esc |

On a computer, a panel shows every key as a button during the race: press the key or click the button. A short click on Go keeps the gas on until you click it again or brake, so the mouse is free to steer. The repair buttons turn orange when the engine or wheels need fixing. Small windows show fewer buttons. Short tips also appear when they help, for example when to hold a key for boost. They use the button names on phones and the gamepad names when a gamepad is connected.

### Messages, emojis and laughs

All nine message buttons stay on the screen during the race. Press the key shown on a button, or click or tap it: the message appears at the top of the screen and its own sound plays, louder than the engine. The Messages button hides or shows them. In a live race all players see it; against the computer, a rival near you often answers.

The same messages also come by themselves, with their sounds, while their button lights up:

| Moment | Message |
|---|---|
| The race starts | 🍀 Good luck! |
| You pass a car | 👏 Nice move! |
| You pass a car with turbo or boost | 😂 Haha! |
| You jump for 0.8 seconds or more | 😮 Wow! |
| A strong drift, or your fastest lap | 🔥 On fire! |
| You take the lead, or win | ❤️ Love it! |
| You touch another car | 🙏 Sorry! |
| You crash | 😭 Oh no! |
| You finish | 🏁 Good race! |

For the amazing moments, emojis fly up and the fans laugh and cheer. In a live race, the other players see and hear them too. All sounds are made in code, and M turns them off.

Players in a live race need the same version of the game, so everybody should reload the page after an update.

### Driver profile

The card at the top of the menu shows your driver's face, with **−** and **+** to set the age. **Edit driver** sets age (6 to 85), height, racing experience, skin, hair, glasses and beard, with a live picture. Age changes the driver: children are smaller, older drivers get grey hair and wrinkles. Experience (Beginner, Some races, Skilled, Expert) picks the driving help and how strong the rivals are; you can still change both by hand. In a live race the other players see your looks and your experience, but never your age or height: those stay on your device.

### Lap winners and race awards

In a Grand Prix, a large banner with the driver's face shows who won each lap: the first car across the line, with its lap time. A panel stays on the screen during the race with the lap winners, who leads this lap, and who holds each award right now. On phones it shows them one at a time. New fastest laps, and a player's best jump or drift so far, are announced too. After the ceremony, the results list every lap winner and six awards: fastest lap, most passes, longest jump, best drift, top speed and best comeback (most places gained from the start). Computer drivers can win too, except for drifts. In a live race, the room owner's game decides, so everyone sees the same winners.

### Live race table

During a Grand Prix, the table on the left shows every car's place, speed, and distance and time from you. ▲ means the car is in front of you, ▼ behind you. Green means you are catching the car in front; orange means the car behind is catching you. A row flashes green or red when a car gains or loses a place. Phones show only the car in front and the car behind.

### Map

You are the large yellow arrow, which points where you drive. Every other car is a disc in its own colour with its race position. In a live race, friends have a white ring and their name. Press N, or click or tap the map, to switch between the whole track and a close view that turns with you. A red ring flashes around a car that has crashed.

### Steering wheel on laptops and desktops

A steering wheel on the screen turns with your car. In the menu or on the pause screen you can choose its design, put it on the left or right, or turn it off.

### Phones and tablets

The game shows touch buttons as soon as you touch the screen. Turn the steering wheel with your left thumb, and it springs back when you let go; brake, drift, boost and turbo are under your right thumb. Yellow buttons appear when the engine or wheels need fixing.

You can change these in the menu or on the pause screen:

- **Choose your steering:** five steering wheels (Sport, Race, Classic, Rwanda and Rally), buttons, a slider, or tilting the device. The game asks before your first race on a touch screen. Tilt needs the game to be online (https), and an iPhone or iPad asks for permission first.
- **Steering side:** left or right. The other buttons move to the other side.
- **Adjust the steering:** change the size, the height, the distance from the edge, and how see-through it is, while you see it on the screen. An option is hidden when the screen has no room for it.
- **Steering feel:** soft, normal or quick.
- **Gas:** automatic, or by hand with a Go button.

The menu also has a **Full screen** choice, on devices that allow it.

Gamepads work too: left stick steers, right trigger goes, left trigger brakes, A is boost, B or RB drifts, X is turbo, Y changes camera, LB looks back, D-pad up and down fix the engine and wheels, and Start pauses.

## Features

- Realistic crashes: cars spin, lift, roll and slide, lose wings and wheels, and leave debris. Badly damaged rivals retire, yellow flags warn the others, and marshals put you back on the track
- A "Light" crash setting for easier racing
- Six drivers to choose from, and you can give yours a name
- Crowds with varied faces, hair and clothes who wave, clap, film and jump, and cheer louder when you pass or overtake
- A driver's view with a leather and metal steering wheel, moving hands, and a small screen with shift lights, gear and speed
- Phones that can vibrate let you feel crashes and rough ground (not on iPhone)
- Detailed F1 cars with a visible driver, halo, steering wheel, sponsors and race numbers
- Pit building, race control tower, covered grandstands, light masts, footbridges and big screens
- Over 5,000 trees (acacia, eucalyptus, shade trees, banana plants and palms) that sway in the wind, drawn with instancing and three levels of detail
- Volumetric clouds that drift with the wind and throw moving shadows on the hills and track
- Three layers of shadow maps: sharp beside the car, wide over the hills (High graphics)
- Global illumination: light bounces off grass, red soil and track, with soft darkening where things meet
- Screen reflections on the wet track, car paint and glass, and bloom around bright lights (High graphics)
- Particles: tyre smoke, red dust, flying soil, rain spray, sparks and turbo flames
- "Rwanda Grand Prix F1 2031" on boards, walls, bridges and the road itself
- 3D awards ceremony with trophies, flags, a fanfare, confetti and spray (press Enter to skip)
- Sunny, rain and night races; rain makes the track slippery
- Coins to collect and a garage with four lasting upgrades
- Eight awards to unlock
- Three ways to drive, in the menu and on the pause screen: Automatic (the car drives), Hybrid (you steer, the car brakes for corners and helps you stay on the road) and Manual (you do everything, with a Brake sign before corners)
- A 20 m wide track, strong cornering grip, and a car that slowly repairs itself when you drive cleanly
- Drifting that charges a turbo: hold longer for a bigger one
- Jump ramps, turbo pads and green repair pads, marked on the minimap
- Quick engine and wheel repairs while you drive: 3 seconds at reduced power
- Pit stops with a crew, tyre choice, repairs and engine service
- Track limits, collision and wrong-way penalties, and championship points
- 243 countries and territories to race for, with a search box
- English and Kinyarwanda
- High and Low graphics settings

## See how many people play

Sign in to the admin page (below). Before the login service is set up, add `#stats` to the end of the game's address instead. The page shows who is online and racing now, the total players, visits and races, and the last seven days.

- A "player" is one browser on one device. The same person on a phone and a laptop counts as two, and clearing the browser's data counts them again.
- Games opened on `localhost` are left out of the totals, but do show under "Online now".
- No names, countries or ids are saved. Totals are kept in the login service's database, or by [Abacus](https://abacus.jasoncameron.dev), a free public counter, until that is set up. "Online now" uses the same public relays as live races. Like any website, these services can see a player's network address.
- Browsers that ask not to be tracked (Do Not Track or Global Privacy Control) are not counted.
- Someone could add false counts, so treat the numbers as a good guide, not as proof. On `#stats`, anyone who knows the address can see them, and a counter that nobody uses for about five months is deleted.

## Admin page

Open `admin.html` next to the game, for example `https://your-site/admin.html`, to control the game for all players:

- open or close the game, with a message
- show news in the menu
- switch live races, Grand Prix, championship, time trial and road tour on or off
- set laps, difficulty, weather and damage for everyone, and how many coins a race pays
- switch cars off or change their engine power, and rename the computer drivers
- choose the language and country new players start with, and block words in live race names
- see the player numbers, and bring back earlier settings

**Signing in.** The admin page has sign in, sign up and forgot password. [Supabase](https://supabase.com) keeps the accounts and sends the emails. Someone who signs up can do nothing until the owner lets them in under **People**. Owners and admins also type a 6-number code from an authenticator app on their phone. Closing the page signs you out, and so does leaving it for 15 minutes.

**How it works.** The settings, the counters and the list of changes are in the Supabase database. The rules in `setup.sql` check every request on the server: players can only read the settings and add one to a counter. Open games look for new settings every three minutes, and changes wait until a player is back in the menu. The page cannot remove a player from a race that is running: only the room owner can do that. The game runs in each player's browser, so a skilled person could get around these settings on their own device, or add false counts.

**Setting it up.**

1. Create a Supabase project and run `setup.sql` in its SQL editor.
2. Run the last line of that file with the owner's email. Do not save the email in this repository.
3. Under Authentication, keep **Confirm email** on, set the minimum password length to 12, turn on authenticator app codes, and add the address of `admin.html` to the redirect URLs.
4. Put the project address and its **publishable** (or anon) key in `login.json`. That key is made to be public. Never put the secret or service_role key there.
5. Sign up on the admin page with the owner's email.

**Practice login on your own computer.** Run `node dev/login-server.mjs` and serve the game on port 8264. The first run makes practice accounts with random passwords in `dev/seed-logins.json`, which git ignores. They work only on that computer, and everything is forgotten when the program stops.

Until `login.json` is filled in, nobody can sign in and the game uses its usual settings. The numbers are then on the `#stats` page; afterwards they are only on the admin page.

## Code

The whole game is in `index.html`: styles, text, track, people, cars, physics, rivals and sound. People, buildings and crowd sounds are all generated in code, with no downloaded models or recordings. The RwF1 logo files are in `logo/`, and `manifest.webmanifest` holds the home screen name and icons. There is no build step. The game uses [Three.js](https://threejs.org) 0.160.0, flags from [flag-icons](https://github.com/lipis/flag-icons) 7.2.3 (MIT licence, loaded from jsDelivr when needed), and [PeerJS](https://peerjs.com) 1.5.4 for live races, loaded only when you open or join a room.
