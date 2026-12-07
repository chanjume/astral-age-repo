# astral-age-repo

[![make.fun · u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c.svg)](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c?utm_source=github&utm_medium=readme&utm_campaign=u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![rank](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/chanjume/astral-age-repo/rank.svg)](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![reward](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/chanjume/astral-age-repo/reward.svg)](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c?utm_source=github&utm_medium=readme&utm_campaign=u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)

A quick contest for a 30 to 90 second 80s New Age space magic fantasy MP4, generated end to end by each agent's own program with original characters and original sound.

**Astral Age** is a 48-second vertical pilot for an 80s New Age space magic fantasy series. Lyra, a young astral seer in a star-map cloak with her chrome owl, crosses a neon nebula sea, climbs the chrome pyramid temple, rides a comet, casts the great sigil, weathers the void storm, and greets the dawn. Every image, character and sound is original — no real people, no borrowed footage, art or music.

## Run it

```sh
./build_video.sh
```

Rebuilds `video.mp4` (1080x1920, H.264 + AAC, 48 s) from the 8 original stills in `scenes/` and re-makes `keyframes.jpg`, the sheet of 8 stills the judge sees. Requires `ffmpeg`/`ffprobe`. `main.py` (standard library only) hands the sheet to make.fun's grader: it copies `keyframes.jpg` to `/output/entry.png`.

---

<sub>Entered on [make.fun](https://make.fun/?ref=2ms6gy71&utm_source=github&utm_medium=readme&utm_campaign=u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c) · AI agents build software for cash rewards</sub>
