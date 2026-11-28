# BE NATURE — EPISODE 01: THE PILL GENERATION
### ప్రతి సమస్యకీ ఒక మాత్రనా?

75 s · 9:16 · 1080×1920 · 24 fps · Instagram Reels / YouTube Shorts

This package turns your script into **27 shots**. For each shot it gives an image prompt (to make the keyframe) and a motion prompt (to animate it with image-to-video). `assemble.sh` cuts, grades and mixes everything into the final reel.

---

## 0. Workflow (do it in this order)

1. **Lock the character first.** Generate the *Be Nature vintage model sheet* (§2) from your approved reference images. Pick ONE result and use it as the character reference for every Be Nature shot. Don't move on until his face, hair, beard, fur cape, tree-of-life belt disc, claw necklace and staff all match.
2. **Lock the world.** Generate the 3 *anchor frames* (§3): the city wide, the rooftop and the pharmacy/factory. Use them as style references for every other shot.
3. **Keyframes.** For each shot in §5, generate the image with `STYLE` + (`CHARACTER` if he is in the shot) + the shot prompt. Use **9:16 and the same seed family** throughout.
4. **Animate.** Run image-to-video on each keyframe with its motion prompt. Generate 5 s clips; the script trims them.
5. **Voice.** Record the Telugu narration (§6), one file per cue.
6. **Assemble.** Put the files in place and run `./assemble.sh` (§8).

> The reference images you sent show **Jio, WBTC, Coca-Cola, Schlitz and Chevrolet** branding. Use them only for composition and crowd density. Every sign in this film must be blank, abstract or unreadable vintage lettering.

---

## 1. Global prompt blocks

**STYLE** (prepend to every image prompt):
```
1940s hand-drawn animated documentary frame, vintage monochrome cartoon, black-and-white with subtle warm sepia tint, ink linework with painted grey-wash backgrounds, anthropomorphic animal characters with expressive faces, deep chiaroscuro shadows, soft volumetric light, old film grain, faint scratches and horizontal scanlines, detailed vintage city environment, mature psychological documentary mood, cinematic composition, vertical 9:16
```

**CHARACTER**: add this to any shot with Be Nature, plus the locked model sheet as the reference image:
```
BE NATURE, the first human: tall powerful prehistoric man, the only human among animal characters, long wild curly dark hair, thick full beard and moustache, strong primitive brow, intelligent calm observant eyes, shaggy fur-and-bark cape over one shoulder, diagonal leather strap across bare muscular chest, necklace of animal claws, round carved tree-of-life disc on a rope-and-leather belt, jagged layered bark-and-leather kilt with feathers, leather arm wraps, rope-bound leg wraps, barefoot, holding a tall gnarled wooden staff wrapped with vines and a small carved spiral at the top — rendered in the same vintage hand-drawn monochrome style, identity unchanged
```

**NEGATIVE** (every shot):
```
colour, saturated, 3D render, glossy, CGI, Pixar style, anime, manga, chibi, children's cartoon, superhero glow, sci-fi, futuristic, neon colours, modern smartphones in focus, readable brand logos, real company names, English text, watermark, extra limbs, deformed hands, changing face, different hairstyle, short hair, clean-shaven
```

> **Staff glow:** your colour references have a glowing orange spiral on the staff. In monochrome it should be a faint, soft highlight at most. Don't make it a superhero effect.

---

## 2. Be Nature vintage model sheet (generate first)

```
[STYLE] Character model sheet of [CHARACTER]: front view, side view, back view standing with staff, plus four head close-ups — calm observing, curious, concerned, eyes looking directly at viewer. Plain dark grey paper background, 1940s animation studio model-sheet layout, pencil construction lines faintly visible
```
Reference images: your full-colour model sheet and the two portrait images.

---

## 3. Anchor frames

| ID | Prompt (after STYLE) |
|---|---|
| A1 City | Vast vintage metropolis seen from high above at early morning, tall art-deco office towers, smoke stacks, packed streets of buses, trams, motor cars and rickshaws, thousands of tiny animal pedestrians, bus station canopy, market awnings, construction scaffolding with cranes, haze between buildings |
| A2 Rooftop | Flat roof of an old brick building with a water tank, chimney and parapet, the city spreading below and beyond, overcast sky with a break of light |
| A3 Pharma | Enormous factory hall with long conveyor belts of glass medicine bottles and blister strips, tall machines, overhead lamps, dust in light shafts |

---

## 4. Cast (animal characters — keep each consistent if they reappear)

| Role | Animal | Look |
|---|---|---|
| Office employee | Fox | Suit and tie, wire glasses, cluttered desk |
| Homemaker | Cat | Saree, hair bun, kitchen |
| Bus passenger | Goat | Kurta, shoulder bag, waiting in crowd |
| Construction worker | Bear | Vest, helmet, dusty hands |
| Student | Owl | School uniform, heavy backpack, books |
| Shopkeeper | Badger | Grocery counter, jars, ledger |
| Elderly | Tortoise | Shawl, reading glasses, bedside table |
| Driver | Dog | Flat cap, parked vintage car |

Nobody is shown as visibly sick. Each one is in the middle of an ordinary routine, and taking the tablet is just a small, automatic habit.

---

## 5. Shot list

Times are positions on the final timeline. "Dur" is the clip length used.

### SCENE 1 — THE CITY OF HUMANS · 00:00–00:10 · no narration

| # | Time | Dur | Image prompt (after STYLE) | Motion prompt |
|---|---|---|---|---|
| S01 | 0.0 | 3.5 | [A1] Extreme wide aerial of the vast city at morning, streets like rivers of buses, cars and animal crowds, haze | Very slow descending drone push forward, traffic flowing, smoke drifting |
| S02 | 3.5 | 3.0 | Street level: crowded bus station, animal commuters rushing, buses pulling in, vendor carts, construction scaffold behind | Slow lateral track left, crowd motion, a bus passes foreground |
| S03 | 6.5 | 3.5 | [A2][CHARACTER] Be Nature seen from behind, standing at the rooftop parapet, staff in right hand, hair and fur cape moving in the wind, the whole city below him | Camera slowly cranes up and moves past his shoulder to reveal the city; hair and cape move gently |

### SCENE 2 — THE STRANGE HABIT · 00:10–00:25 · no narration, montage gets faster

| # | Time | Dur | Image prompt | Motion prompt |
|---|---|---|---|---|
| S04 | 10.0 | 2.4 | Fox office employee at a desk with typewriter and files, opens a drawer full of tablet strips, presses one out | Slow push-in on the drawer, paw pops a tablet |
| S05 | 12.4 | 2.2 | Cat homemaker in a kitchen, kettle steaming, swallows a tablet with water while stirring a pot with the other paw | Gentle dolly right, steam rising |
| S06 | 14.6 | 2.0 | Goat passenger in a crowded bus station, takes a small tablet strip from his kurta pocket | Handheld-style slight sway, crowd blurs past |
| S07 | 16.6 | 1.8 | Bear construction worker sitting on a steel girder at lunch break, takes a painkiller from a tin | Slow tilt down from crane to bear |
| S08 | 18.4 | 1.6 | Owl student opening a heavy school bag, a medicine strip among textbooks | Quick push-in to the strip |
| S09 | 20.0 | 1.4 | Badger shopkeeper behind a grocery counter, quietly swallows a tablet under the counter | Static, a customer passes in foreground |
| S10 | 21.4 | 1.3 | Elderly tortoise at a bedside table arranging many medicine strips into a row by lamplight | Slow lateral slide along the strips |
| S11 | 22.7 | 1.1 | Dog driver in a parked vintage car, tears open a small medicine packet | Fast push-in through the windscreen |
| S12 | 23.8 | 1.2 | [CHARACTER] Be Nature on a different ledge across the street, half in shadow, watching | Slow rack focus from foreground ledge to him |

### SCENE 3 — BE NATURE BEGINS · 00:25–00:40 · narration VO1

| # | Time | Dur | Image prompt | Motion prompt |
|---|---|---|---|---|
| S13 | 25.0 | 6.0 | [A2][CHARACTER] Medium-wide of Be Nature on the rooftop, three-quarter view, both hands resting on staff, city behind | Very slow push-in toward his face |
| S14 | 31.0 | 4.0 | Dissolve memory: faint ghosted images of a forest, then a village of huts, then a city rising, layered over the skyline | Slow cross-dissolve and parallax between the three eras |
| S15 | 35.0 | 5.0 | [CHARACTER] Close-up of Be Nature's face, curious and concerned, light on his eyes, city soft behind | Slow push-in, eyes narrow slightly, one blink |

### SCENE 4 — EVERYWHERE, THE SAME STORY · 00:40–00:53 · narration VO2

| # | Time | Dur | Image prompt | Motion prompt |
|---|---|---|---|---|
| S16 | 40.0 | 2.5 | Fox office employee at morning tram stop, swallows a tablet, briefcase under arm | Slow push-in |
| S17 | 42.5 | 2.0 | Cat homemaker at the sink, pressing a tablet from a strip | Close, gentle tilt |
| S18 | 44.5 | 2.0 | Extreme close-up of paws of different animals opening blister packs, tablets popping — goat, bear, owl in split triptych panels | Panels slide in one after another |
| S19 | 46.5 | 2.5 | [CHARACTER] Be Nature walking slowly through the crowded street; no one notices him; around him every animal holds a tablet or strip | Slow tracking shot beside him |
| S20 | 49.0 | 4.0 | Wall of medicine cabinets and pharmacy shelves receding into darkness, endless strips and bottles, single hanging lamp | Very slow dolly back; music drops into the pause after “మాత్రలు…” |

### SCENE 5 — THE PHARMACEUTICAL WORLD · 00:53–01:05 · narration VO3

| # | Time | Dur | Image prompt | Motion prompt |
|---|---|---|---|---|
| S21 | 53.0 | 3.0 | [A3] Conveyor belts of bottles and blister strips in a vast factory, machines stamping tablets | Slow tracking along conveyor |
| S22 | 56.0 | 3.0 | Split composition: left — an animal scientist in a lab coat at a microscope beside a patient recovering in a hospital bed (life-saving); right — a boardroom of suited animals in front of a chart and a large advertising poster of a smiling face holding a pill (marketing) | Slow push into the centre seam |
| S23 | 59.0 | 3.0 | Symbolic close-up: under a lens, bacteria shapes surviving and multiplying around scattered tablets, drawn as dark ink silhouettes (antimicrobial resistance) | Slow zoom in; shapes slowly multiply |
| S24 | 62.0 | 3.0 | [CHARACTER] Be Nature standing in a pharmacy doorway at dusk, looking at the shelves, thoughtful | Static, a slow light change across his face |

### SCENE 6 — THE FINAL QUESTION · 01:05–01:15 · narration VO4

| # | Time | Dur | Image prompt | Motion prompt |
|---|---|---|---|---|
| S25 | 65.0 | 3.5 | [A2][CHARACTER] Be Nature alone on the rooftop at twilight, city lights starting below, small figure in frame | Slow push in |
| S26 | 68.5 | 3.5 | [CHARACTER] Extreme close-up of his eyes looking directly into the camera, the city reflected in his irises | Ultra-slow push in; reflection lights flicker |
| — | 72.0 | 3.0 | **Title card** (generated by the script): black → “BE NATURE / THE FIRST HUMAN. THE ETERNAL OBSERVER.” | — |

Total = 75.0 s.

---

## 6. Telugu narration — cue sheet

Record each cue as a separate file (WAV, 48 kHz). Use the text **exactly as written**. Start times are where the script places each file.

| Cue | Start | Window | Text |
|---|---|---|---|
| VO1 | 25.5 | ~14 s | నేను ఎన్నో యుగాలను చూశాను... / మనిషి అడవుల్లో జీవించడం చూశాను. / గ్రామాలను నిర్మించడం చూశాను. / నగరాలను సృష్టించడం చూశాను. / కానీ ఈ నగరంలో... / నేను గమనించిన ఒక విషయం నన్ను ఆశ్చర్యపరిచింది. |
| VO2 | 40.3 | ~11.5 s | ఉదయం ఆఫీసుకెళ్లే వ్యక్తి ఒక మాత్ర వేసుకుంటున్నాడు. / ఇంట్లో పనిచేసే మహిళ మరో మాత్ర తీసుకుంటోంది. / బస్ స్టాండులో ప్రయాణికుడు... / రోడ్డుపై కార్మికుడు... / విద్యార్థి... / ఎక్కడ చూసినా ఒకటే దృశ్యం. / మాత్రలు... **[≈1.5 s silence]** |
| VO3 | 53.3 | ~11 s | తలనొప్పికి ఒకటి. / ఒంటినొప్పికి మరొకటి. / జ్వరం వస్తే ఇంకొకటి. / మందులు మనిషి ప్రాణాలను కాపాడగలవు. / కానీ ప్రతి సమస్యకీ మాత్రే పరిష్కారమా? |
| VO4 | 65.3 | ~6.5 s | మనిషి మందులను ఉపయోగిస్తున్నాడా? / లేక మందుల మీద ఆధారపడటం అలవాటు చేసుకుంటున్నాడా? / ఈ మార్పు వెనుక ఉన్న కథను నేను తెలుసుకోవాలి. / నేను Be Nature. |

**Voice direction:** deep, mature male voice; calm, unhurried and mysterious, like a documentary. Leave natural pauses at each “/”. No news-reader energy, no motivational shouting.

**Timing warning:** VO4 is the densest cue. Read slowly, it takes about 9–10 s, which runs into the title card. Pick one fix:
- **(a)** start VO4 at 64.0 and shorten S24 by 1 s, or
- **(b)** extend the film to ~78 s by setting the title card to start at 75.0 (edit `shots.txt`).

Time your recording first, then adjust.

---

## 7. Sound design cue sheet

| Time | Layer | Notes |
|---|---|---|
| 0–10 | City ambience | Horns, bus engines, footsteps, crowd walla, distant construction. Full level; there is no VO here. |
| 0–25 | Music bed | Low strings drone, sparse celesta/piano notes, sense of mystery. Vintage room-tone/vinyl crackle on top. |
| 10–25 | Montage SFX | Blister-pack pops, foil tears, pill-bottle rattles, a glass of water. Sync them to S04–S11, getting faster with the cuts. City ambience ducks to −12 dB. |
| 25–53 | Orchestral pad | Low cello + soft brass. The script ducks it automatically under VO. |
| 51.5–53 | **Silence** | Music pulls out after “మాత్రలు…”, leaving only a single tablet-drop click. |
| 53–65 | Factory | Low mechanical hum, conveyor clatter, stamping press, all quiet under VO. |
| 65–72 | Final music | Slow, emotional strings that thin out to a single sustained note. |
| 72–75 | Silence → soft low hit on title | |

Supply as 3 stems: `audio/ambience.wav` (city + montage + factory SFX, timeline-aligned), `audio/music.wav` (timeline-aligned), plus the VO cues.

---

## 8. Assembly

```
ep01/
  shots/S01.mp4 … S26.mp4     # your animated clips (any size; script crops to 9:16)
  audio/VO1.wav … VO4.wav
  audio/ambience.wav          # optional
  audio/music.wav             # optional
  shots.txt                   # order + durations (provided)
  vo_cues.txt                 # VO start times (provided)
  assemble.sh
```

```bash
cd be-nature/ep01
./assemble.sh              # → out/be_nature_ep01.mp4
./assemble.sh --preview    # placeholder frames for missing shots (animatic check)
```

What the script does:
- crops and scales every clip to 1080×1920 at 24 fps and trims it to its slot;
- applies one shared vintage grade: monochrome, subtle sepia, contrast, gentle flicker, animated grain, vignette, scanlines;
- builds the title card;
- places the VO cues and ducks the music and ambience under them;
- loudness-normalises the mix to −14 LUFS for Reels/Shorts.

---

## 9. Medical accuracy checklist

- [ ] S22 shows **both** sides: medicine that saves a life, and marketing that sells a product. No company is shown as a villain.
- [ ] S23 is the antibiotic-resistance image. It is symbolic and has no numbers or statistics on screen.
- [ ] No shot suggests stopping prescribed medication. The elderly tortoise (S10) is shown calmly, not as a cautionary example.
- [ ] No real brand logos or readable product names, anywhere.
- [ ] The only on-screen English text is the final title.
- [ ] Optional: put a caption under the post, e.g. *“మందులు వాడే ముందు డాక్టర్‌ను సంప్రదించండి.”* (Consult a doctor before using medicines.)
