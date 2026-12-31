# Podcast Video Editing

A Claude skill for editing multi-camera podcast and interview videos in Adobe Premiere Pro. It works like an assistant editor: your camera cuts stay yours, you see a preview of every change, and nothing is exported until you approve it.

## What it covers
- Building an episode: title, hook, transition, conversation, end slate
- Animated captions for the hook and key-point cards for the conversation
- Music that opens and closes the video, with quiet sound effects under the voice
- Removing wall reflections and marks without damaging nearby lines
- Previews, versioned sequences and verified exports

## Requirements
- Claude Code with skills enabled
- Adobe Premiere Pro and an MCP connector that can control it
- macOS for the export check script; the editing guidance works on any system

## Install
Download this repository and put its files in a folder named `podcast-video-editing` inside `~/.claude/skills/`. The result should be:

```text
~/.claude/skills/podcast-video-editing/SKILL.md
```

Start a new Claude Code session, then ask for an edit or type `/podcast-video-editing`.

## Example requests
- "Build this episode with a title, my hook shot, the podcast and the end slate."
- "Remove the light reflection from every wide shot and show me a preview."
- "Good to go. Export it and replace the old file."

## Make it yours
The house style reflects one editor's taste. Edit that section in `SKILL.md` to change the default structure, captions, cards, music and sound levels. All numbers are starting points.
