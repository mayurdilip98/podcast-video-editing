---
name: podcast-video-editing
description: Edit, revise, preview and export multi-camera podcast or interview videos in Adobe Premiere Pro. Use when the user wants an episode assembled (title, hook, main conversation, end slate), or asks for hook captions, key-point cards, music, sound effects, transitions, wall or reflection clean-up, a preview of changes, or a final export, including short requests such as "fix this shot" or "export it" when the project is a podcast or interview. Not for other kinds of video.
---

# Podcast video editing

Work like an assistant editor. The user owns the creative decisions and the camera cuts. You do the hands-on work, check it, and show it before anything is rendered.

## Rules that always apply

1. **Preview first, export only on approval.** After any change, save the project, show a preview and stop. Export only when the user clearly says so ("export", "good to go"). A request for a fix is not approval. One approval covers retries of the same export, but not a version with new changes.
2. **Leave a running render alone** unless the user asks you to stop it. A file rendered before the latest fix must never become the final: name it and say not to use it.
3. **Never edit the user's original sequence.** Duplicate it and name copies `<Episode> - Edit v1`, `v2`, `v3`. Keep earlier versions.
4. **Keep the user's camera cuts** unless they ask for cut changes. When moving clips, move all cameras and audio together so sync holds.
5. **Apply a fix everywhere it belongs.** "In all the main camera shots" means every one. List the matching clips, fix them all and report the count.
6. **Be honest about your senses.** You can inspect frames and measure audio, but you cannot watch or listen as a viewer does. Say which moments need the user's eyes or ears.
7. **Do the hands-on work yourself.** Use every tool you are permitted to use, make routine decisions, and deliver the finished result. Hand the user a step only when it needs their sign-in, their permission or a creative choice, and give all such steps at once.
8. **Never force Premiere to quit** without the user's clear OK and a verified save. See the notes on restarting.
9. **Keep working files in the project folder.** Patches, graphics sources and scripts needed for revisions must survive a restart, so do not leave them in temporary folders.

## Workflow

### 1. Understand the project
- Read the folder, the sequences and any stored transcript before proposing anything.
- Work out which camera is wide and which are close-ups, which take is used, and which audio track is live.
- Confirm which project file to work in. Users often save a separate copy for you.
- Check the Premiere connection before planning the edit. See [references/premiere-notes.md](references/premiere-notes.md).

### 2. Confirm the build in one short table
List order, part, source and length, then start. Default structure:

| Order | Part | Default treatment |
|---|---|---|
| 1 | Title | About 5 seconds, topic as heading plus subheading |
| 2 | Hook | The strongest line, 10 to 15 seconds, usually already chosen by the user |
| 3 | Transition | A clear break between the hook and the conversation |
| 4 | Main podcast | The user's existing cut, with key-point cards |
| 5 | End slate | Logo animation, with the opening music |

Use the user's title wording exactly.

### 3. Apply the house style

These are defaults, not fixed rules. The user's instructions for the episode come first. Treat every number here as a starting point to adjust.

**Title**
- Match the tone to the subject and audience before designing. A serious or professional topic needs a serious title: strong type, restrained motion, a visual idea drawn from the topic.
- Avoid bouncing letters, rainbow colours and playful motion unless asked for. "Quick" means short and punchy, not childish.

**Music**
- Start tense, alert music with the title and carry it through the hook. Duck it under the voice and resolve it at the transition.
- Reuse the same music on the end slate and mute the slate's own audio, so the video opens and closes alike. Extend the final logo frame if the fade needs room.
- Remind the user to confirm they have the rights to any music or effects they did not make.

**Hook captions**
- Use animated word-by-word captions **on the hook only**, timed to the speech.
- Let a few key words act out their meaning. Keep the rest clean and readable.

**Main podcast**
- Do not caption the whole conversation. Show important points as short cards with a highlighted headline, and reveal list items as they are spoken.
- Put cards beside the speaker on close-ups, never over a face or body. Check each card, because speakers shift position during a take.
- Spread cards through the episode so interest holds from start to end.
- Take wording from the transcript, but list names, dates, numbers and claims for the user to verify. Automatic transcripts make mistakes.

**Sound effects**
- Add soft sounds as cards and list items appear: a light whoosh, a quiet highlight, a small tick.
- Keep them well below the voice, starting about 20 dB under it. Recheck wherever the speaker is quieter.

**Reference videos**
- Take mood, pace and type style from a reference. Do not copy it.

### 4. Clean up the picture
Follow this for reflections, marks or objects on a wall or set:
1. Check that the camera is locked off and nobody crosses the area. If so, one still patch can cover every shot from that camera. If not, the patch must be tracked or masked.
2. Before patching, note every line that runs through or near the area: screen edges, stripes, panel joints, shadows.
3. Rebuild those lines **along their whole length**. Measure angle, thickness and softness where the line is clean, then continue it. A line that fades, smudges or stops partway is a failed patch.
4. Check matching details on the other side of the frame, even if the user mentioned only one side.
5. Compare the patch with the original *inside Premiere*. Colour conversion can shift a PNG by a few levels, so compensate and relink.
6. Inspect at high zoom with boosted contrast, in at least three shots spread across the episode.

### 5. Preview
Save, then show only what changed:
- **Picture:** a before-and-after image, zoomed in on the changed area.
- **Sound:** a short sample mixed with the real voice, not the effect alone.
- **Motion:** the sequence name and exact times to play in Premiere.

Put previews in `Previews/<version>/`. Finish by asking for changes or approval, then wait.

### 6. Revise
- Find the exact spot the user means by zooming in before changing anything. If their wording is unclear, compare the area with the original frame.
- Fix the root cause, check the neighbouring area for the same fault, and send a new preview.
- Once approved, do not ask again for the same export.

### 7. Export and verify
1. Confirm the right sequence is active and the project is saved.
2. Export at the sequence's own size and frame rate, using a high-bitrate H.264 preset unless told otherwise.
3. When replacing a file, export under a temporary name, verify it, then swap it in. Never leave the user without a working file.
4. Run `scripts/check_export.sh "<file>" <expected seconds>`. Growth stopping is not proof of completion: Premiere can make a second pass after the full length is written.
5. Always inspect the finished file as well, because the script does not detect silence or picture faults. Look at frames from each section and every changed area, and measure audio levels across the video.
6. Report path, length, size and what still needs watching or listening.

## Reporting style
- Lead with the result, in plain language and short sentences.
- Give times for everything ("at 4:10"), so the user can jump straight there.
- Correct your own earlier mistakes openly.
- If an older export is out of date, name the file and say not to use it.
