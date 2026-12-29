# GitHub sources researched for the all-in-one pro upgrade (2026-12-29)

The user asked Muse to go to GitHub, find top pro-level video editing
skills that professional editors use, and add them into Muse as one
all-in-one skill. These public repositories were checked on GitHub on
2026-12-29 (Pakistan time). Techniques were adapted in Muse's own words
into `SKILL.md`; no footage, music, logos or creator assets were copied.
Check each repository again before reusing its code or assets, and keep
its licence notice if code is ever copied.

## Main sources

- **browser-use/video-use** — https://github.com/browser-use/video-use
  MIT licence, about 32.8k stars when checked. Transcript-driven editing
  by conversation: cut filler words, color grade, overlay animations,
  burned subtitles, edit decision list before rendering.
- **remotion-dev/skills** — https://github.com/remotion-dev/skills
  Official Remotion agent skills (best practices, create, markup,
  captions, maps, render). Frame-driven React animation, no timers or
  unseeded randomness, typecheck before render.
- **kmilo93sd/agent-video-editor** — https://github.com/kmilo93sd/agent-video-editor
  MIT licence. Editor's judgment with numbers: pacing per video type,
  hooks, J/L cuts, caption timing, audio levels in LUFS/dB, color,
  thumbnails, licensing, review checklist, per-type recipes.
- **NeoTechify/video-editing-skill** — https://github.com/NeoTechify/video-editing-skill
  Code and docs MIT per its README. Phased director workflow (setup,
  rough cut, style, shot list, voice, graphics, transitions, captions,
  sound, QA, export), reference-style learning, preference learning,
  motion physics, automatic QC, partial re-render for revisions.
- **genchebur90-debug/video-editor-skill** — https://github.com/genchebur90-debug/video-editor-skill
  MIT licence. Broadcast audio (two-pass loudness, dialogue cleanup,
  sidechain ducking), subject-tracking vertical reframe, colour
  management, beat-synced pacing, animated captions, pre-publish QC.
- **Aarya2004/Quillwright — editing-video-with-claude-code skill** —
  https://github.com/aarya2004/quillwright/blob/HEAD/.claude/skills/editing-video-with-claude-code/SKILL.md
  Edit-as-text pipeline: Whisper word timestamps, best-take selection
  with written rationale, EDL JSON, cuts landing in silence, LUT grade,
  cue sheet timed to spoken words, self-verification with stills and
  re-transcription.
- **affaan-m/ECC — video-editing skill** —
  https://github.com/affaan-m/ecc/blob/HEAD/skills/video-editing/SKILL.md
  Layered pipeline: capture, organization, deterministic FFmpeg cuts,
  programmable Remotion composition, generated assets only where needed,
  final polish; each tool does the job it is best at.

## How they were combined

- Transcript-first cutting, EDL file and self-verification come from the
  video-use / Quillwright line of skills.
- Pacing numbers, audio levels, caption rules, licensing and recipes
  come from agent-video-editor.
- The phased director workflow, style learning and revision handling
  come from NeoTechify.
- Broadcast audio, smart reframe, beat sync and the QC gate come from
  genchebur90-debug's video-editor skill.
- Remotion markup/render discipline comes from the official Remotion
  skills.
- The user's own standing rules (Roman Urdu replies, character locks,
  sync, captions only when asked, normal movement, credit safety,
  download-link delivery) stay on top of all of it.
