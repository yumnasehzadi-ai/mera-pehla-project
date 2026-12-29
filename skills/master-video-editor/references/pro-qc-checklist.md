# Pro QC Checklist — check before every delivery

Run `scripts/qc-check.sh <finished-file>` first for the measured checks,
then do the eyes-and-ears checks on sampled frames. Do not deliver until
every line passes or the user knowingly accepts the exception.

## Measured (script)

- Duration, resolution, fps and codecs match the brief (Shorts/Reels/TikTok
  1080x1920, YouTube/documentary 1920x1080, 30 or 60 fps consistent).
- Integrated loudness about -14 LUFS for YouTube/Shorts/Reels/TikTok
  (about -16 LUFS for a podcast feed), true peak at or below -1 dBTP.
- No unintended black segments (blackdetect) except a deliberate fade.
- No unintended frozen segments (freezedetect) except a deliberate still
  the user approved; picture-based story scenes must still move.
- No unintended long silences (silencedetect) inside speech; room tone or
  music fills deliberate gaps.
- Frame count matches duration x fps; no dropped or duplicated frame runs.

## Eyes (sampled frames)

- Pull frames at every cut boundary (just before and just after) and at
  every graphic/caption cue; look at them.
- Hook frame carries the title/thumbnail promise; first 3 seconds of a
  Short already show the payoff setup.
- Every graphic has content within its first second and matches the word
  being spoken; amounts named in voice are labelled on screen.
- Captions (only if requested): inside safe zones, low at the bottom,
  never over face/body, readable at phone size, names spelled right.
  If the user said no captions, confirm there are none.
- Text and graphics clear of platform buttons and caption areas on
  9:16 exports; heads never cut off by the reframe.
- Shots match in exposure, white balance and skin tone; grade looks
  intentional on stills, not only in motion.
- Character look, outfit and identity stay locked across scenes.

## Ears (transcript + levels)

- Re-transcribe the finished cut: script complete, no filler left where
  it was meant to be removed, no clipped syllables at cuts.
- Voice even from sentence to sentence, always on top; music roughly
  18-25 dB under the voice and ducked during speech.
- Sound effects land on their graphic/action cue and sit under the voice.
- No audio clicks, pops or dead gaps at joins; J/L cuts sound natural.

## Delivery

- H.264 MP4 + AAC, faststart on; smaller copy beside a large file.
- Attachment plus labelled download link, plain copyable address and
  expiry in the same first delivery message.
- Thumbnail, copy-paste title/description and script included when the
  format wants a pack.
- Say plainly which kind of video it is: real generated motion, local
  moving graphics, or picture-based scenes with camera movement.
