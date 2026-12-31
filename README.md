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

Choose one method. Each installs the skill for all your projects.

### Option 1: One command (macOS or Linux, no Git needed)

Paste this into Terminal:

```bash
mkdir -p ~/.claude/skills/podcast-video-editing && curl -fsSL https://github.com/mayurdilip98/podcast-video-editing/archive/refs/heads/main.tar.gz | tar -xz --strip-components=1 -C ~/.claude/skills/podcast-video-editing
```

### Option 2: Git

```bash
git clone https://github.com/mayurdilip98/podcast-video-editing.git ~/.claude/skills/podcast-video-editing
```

### Option 3: Manual download

1. On this page, click **Code**, then **Download ZIP**, and unzip it.
2. Rename the unzipped folder from `podcast-video-editing-main` to `podcast-video-editing`.
3. Move it into the `.claude/skills` folder in your home folder. Create `skills` if it does not exist. On a Mac, press **Cmd + Shift + .** in Finder to show hidden folders.

### Check that it worked

The files should be laid out like this:

```text
~/.claude/skills/podcast-video-editing/
├── README.md
├── SKILL.md
├── references/premiere-notes.md
└── scripts/check_export.sh
```

Start a new Claude Code session and type `/podcast-video-editing`. If it appears in the list, it is installed.

To use the skill in one project only, put the folder in that project's `.claude/skills/` instead.

### Update or remove

- **Update:** run the Option 1 command again, or run `git pull` inside the folder if you used Git. This can overwrite your own edits, so keep a copy of them first.
- **Remove:** delete the `podcast-video-editing` folder from `~/.claude/skills/`.

## Example requests
- "Build this episode with a title, my hook shot, the podcast and the end slate."
- "Remove the light reflection from every wide shot and show me a preview."
- "Good to go. Export it and replace the old file."

## Make it yours
The house style reflects one editor's taste. Edit that section in `SKILL.md` to change the default structure, captions, cards, music and sound levels. All numbers are starting points.
