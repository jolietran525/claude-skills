# Interactive reading session

A Claude skill for reading academic papers. You give Claude a paper and a goal, and it builds one interactive reader page for a guided session of under 30 minutes.

It is based on metacognition research (plan, monitor, evaluate), multi-pass reading (Keshav), self-explanation (Chi), retrieval practice and prediction.

## What you get
- **A plan:** the paper in 3 plain sentences, and a ranked reading map with minutes per section. Only the two most important sections for your goal are read now; the rest are marked "optional, read later".
- **Short chunks:** one paragraph at a time, each with a plain-English version, and tap-to-define glossary words.
- **Tools you choose**, such as:
  - a mini quiz at the end of each block
  - guessing the results before you read them
  - guessing what key figures show
  - a "one line per chunk" summary box
  - a check that lists parts you skipped
  - a discussion partner that debates the paper with you
- **Session notes** to copy back into the chat. Claude then gives feedback and adjusts the next session.

## First session: a short interview
If the skill does not know you yet, Claude asks a few questions first:
- your field and background
- your language
- what makes you lose focus
- your reading habits
- how long a session should be
- which tools you want to try

Then it starts.

To skip the interview, copy `reader-log.example.md` to `reader-log.md` in this folder, fill it in, and zip the folder yourself to install it. (The zip in `dist/` never includes `reader-log.md`.) Your `reader-log.md` is personal; the repo's `.gitignore` keeps it out of Git.

## Install

### Claude app (claude.ai, desktop, mobile)
1. Download `dist/interactive-reading-session.zip` from this repo. (Or zip the `interactive-reading-session` folder yourself; zip the folder, not the files inside it.)
2. Make sure code execution is on: **Settings > Capabilities** (Free, Pro, Max), or ask your organization owner (Team, Enterprise).
3. Go to **Customize > Skills**, click **+**, then **Create skill > Upload a skill**, and choose the zip.

### Claude Code
Skills you turn on in your Claude account also load in Claude Code when you sign in with the same account. You can also copy the `interactive-reading-session` folder into `~/.claude/skills/`.

## Use it
In a new chat, attach a paper (PDF or pasted text) and say your goal, for example:

> Here's a paper. I want to understand the methods for a class discussion.

Typical goals: "understand", "understand tools/methods", "prepare for a discussion". At the end of the session, click **Copy session notes** on the page and paste them into the chat for feedback.

**Optional:** attach a Claude Project. The skill then keeps a running log of your results in `claude/paper-reading-protocol.md`, so each session builds on the last.

## Requirements and limits
- Works best in the Claude app, where Claude can publish the reader page as an artifact and use the in-page "Ask Claude" features. Elsewhere, the page still works, but Ask falls back to "paste your question in the chat".
- Long verbatim passages are only shown when the paper's license allows copying (e.g., CC BY). Otherwise the page points to the page and paragraph and gives a plain-English version.
