---
name: "interactive-reading-session"
description: "Use when the user gives an academic paper or article (PDF or pasted) and a reading goal: run a guided, interactive under-30-min reading session on one interactive reader page."
---

# Paper reading session

A personalized reading workflow grounded in metacognition research: plan, monitor, evaluate. It also uses multi-pass reading (Keshav), self-explanation (Chi), retrieval practice, prediction and generation. Every session produces **one interactive reader page**. No mind map, no Whiteboard.

The skill adapts to each reader. A new reader is interviewed first (Step 0A). After that, their profile and their results from earlier sessions decide the defaults.

## Reader profile
**First, look for `reader-log.md` in this skill's folder.** It holds the owner's personal profile, confirmed defaults, past results and their own reference page. If it exists and is filled in, use it as the profile, follow it where it differs from this file, and skip the interview (Step 0A). If it is missing or blank, the reader is new: run Step 0A. (`reader-log.example.md` shows the format; a reader can fill in a copy named `reader-log.md`.)

Personal details never go in this file. They go in `reader-log.md` or in the reader's protocol doc (Step 0B). To share the skill with someone, remove `reader-log.md` first.

Fields a profile should cover (do not guess any of them):

- Field / program / role: _
- Languages (first language, comfort reading English, whether they want translation): _
- What makes them lose focus (long paragraphs, unknown words, math or stats notation, other): _
- Background strength (topics, tools or projects to link new ideas to): _
- Background gaps (e.g., ML terms, stats terms): _
- Main metacognitive gap (planning, monitoring, or evaluating): _
- Session length they want (default: under 30 minutes): _
- Things they do not want on the page: _
- Tools they chose to try (see the menu below): _

**Default writing style until the profile says otherwise:** short sentences, everyday words, no idioms. Define each technical word the first time it appears. Explain terms in plain English and in context.

## Step 0A: Interview a new reader (first session only)
Run this when there is no filled `reader-log.md`, no protocol doc and no profile pasted in chat. Keep it short: one round of questions (use AskUserQuestion when available, otherwise a short numbered list). Then start the session in the same turn the answers arrive.

Ask about:
1. **Background:** their field, what they know well (topics, tools, past projects), and what is new to them (e.g., ML terms, stats terms, math notation).
2. **Language:** their first language, how comfortable they are reading academic English, and whether they want translation or plain-English explanations only.
3. **Friction:** what makes them lose focus or stop reading (long paragraphs, looking up words, formulas, dense tables, long papers).
4. **Habits:** do they tend to skip hard parts without noticing, read too slowly, or finish without knowing what they learned? (This points to their main metacognitive gap: monitoring, planning, or evaluating.)
5. **Session length** and anything they already know they do not want (e.g., a timer, a mind map, a long to-do list at the end).
6. **Tools to try:** show the menu below with how each tool did in earlier testing, and let them pick (multi-select). Suggest the confirmed tools as a starting set, and one or two others as experiments.

### Tool menu (results from earlier testing)
These ratings come from earlier sessions with one reader. They are a starting point, not a rule. Each new reader rates the tools for themselves.

| Tool | What it does | Earlier result |
|---|---|---|
| Mini quiz per block | 2 multiple-choice questions with explanations at the end of each block | Strongest tool (5/5) |
| Methods before results + guess card | Read how the study was done, guess the findings, then reveal them | Confirmed for empirical papers (4/5) |
| Figures first | Guess what 2–3 key figures show before reading | Confirmed (4/5); warn if a figure biases the guess |
| Discussion partner | Short debate with Claude about the paper's strengths and weaknesses | Confirmed (felt ready to discuss: 4/5) |
| Key terms first | 4–8 terms shown before each section | Helped for technical papers; weak for essays |
| One line per chunk | "In one line, what did this part say?" before seeing the plain-English version | Confirmed; preferred over a long explain-back after every chunk |
| Explain it back | Explain the main idea in your own words, with confidence rating and a check | Best once per session at Close; one per block only for a discussion goal |
| Skipped-chunk check | Lists chunks left without a line, so every skip is a choice | Useful for readers who skip without noticing |
| Highlight to ask + glossary | Select text to ask Claude; tap underlined words for meanings | Standard on every page |
| Block timer | Countdown per block | Removed: the earlier reader did not want it. Offer only if asked |
| Mind map / Whiteboard | Visual map of the paper | Removed: not wanted. Offer only if asked |

Fill the Reader profile from the answers, say the chosen tools back in one line, and save it (Step 0B).

## Step 0B: Inputs and context (every session)
1. Get the paper and the goal. Typical goals: "understand", "understand tools/methods", "prepare for a discussion". If no goal is given, ask in one short question. Don't start before you have it.
2. Look for the reader's protocol doc `claude/paper-reading-protocol.md` in an attached Project (Projects tool, `project_read`). It holds the profile, the experiment log, the confirmed defaults, the next experiment and the glossary. **Follow it where it differs from this skill.**
   - No doc yet but a Project is attached: create it after the interview with `project_write` (profile, chosen tools, empty experiment log, empty glossary).
   - No Project attached: run the interview (if new), use the answers for this session, and at the end give the reader a short "Reader profile" block they can paste at the start of their next session. Say this in one line.
3. Extract the text with `pdftotext` (reading order) and `pdftotext -layout` to check tables. Render pages with `pdftoppm` and look at the figures. Crop the key figures to PNG (about 200 dpi; trim page headers and captions).
4. Check the license. Show verbatim passages only if the license allows copying (e.g., CC BY), always with attribution (a credit line on the page and a source label on each chunk). If it does not, show a page + first-words pointer per chunk ("PDF p. 10 · the paragraph that starts '…'") plus the plain-English version, and add a box to paste a hard sentence and ask about it.

## Step 1: Plan the content (before building)
Use only the tools the reader chose (or the protocol doc's confirmed defaults). Leave the others out.

- **Field lens:**
  - Data/ML: problem → data → method/model → baselines → metrics → results → ablations → limits.
  - HCI experimental: research question → participants → conditions (IV) → measures (DV) → analysis → findings → threats to validity.
  - HCI qualitative (interviews): research question → participants → data collection → analysis phases → findings → limits. Show the analysis as bottom-up (memos, open codes) then top-down (codebook, deductive coding).
  - Essay/article (no labeled sections): three threads: story → history → argument. The author's "I" sentences carry the argument. Add a "who's who" table and a timeline when there are many names and dates.
  - Other fields: build a similar lens from the paper's own structure.
- **Bird's-eye (2–5 min):** the paper in 3 plain sentences, one line on why it matters for the reader's field, and a simple diagram (pipeline, study design, or timeline). When the session guesses results, keep it **spoiler-free**: hide the findings sentence behind "show after Block 1".
- **Ranked reading map:** every section gets importance for *this goal* (1–3 stars), density (1–5), **estimated minutes**, and when: Block 1, Block 2, optional (read later), or skip-safe. Session 1 = the two most important sections for the goal. For empirical papers with the guess card, Block 1 = methods and Block 2 = findings.
- **Figures first (3–4 min, empirical papers, if chosen):** pick 2–3 key figures or tables. For each: a one-line "what do you think this shows?" box, then a hidden plain explanation. **Lock the main results table or figure** until the reveal in Block 2.
- **Guess card (if chosen):** a "?" card placed right before the chunk that reveals the findings: 1–2 guess boxes. Compare at Close.
- **Per section:**
  - Key terms first (if chosen): 4–8 terms. Card open for technical papers; closed by default for essays and low-jargon texts.
  - Chunks of one paragraph, about 60–200 words. Each chunk: a one-line *gist*, the original text (or pointer), a plain-English version with an analogy where useful (link it to the reader's background strengths from the profile), and optional extras (stats translator, cheat-sheet, small SVG, figure, interactive table with a plain meaning per row).
  - Label details **skip-safe** or **need this**, especially for readers whose gap is monitoring.
  - Mini quiz per block (if chosen): 2 multiple-choice questions with explanations.
  - Explain-back (if chosen): once per session at Close (main idea of the paper). One per block only when the goal is a discussion or the reader asked for it.
- **Remaining sections:** list them in the reading map as "optional, read later". Do not put them in the Close step. If one matters for the goal, give a 3-sentence summary in the hand-off feedback instead.
- **Glossary:** about 40–60 terms with variants (plural forms, abbreviations). Each definition is one or two plain sentences. Underline the first use in each chunk; tapping it shows the meaning. Skip terms the reader's profile says they already know well.
- **Discussion partner material (if chosen):** a list of real strengths and weaknesses of the paper (sample, design, analysis, inconsistencies you found in the text), checked against the text.
- **Verify every number, name and claim** against the extracted text before building. Note real errors in the paper (e.g., a figure number that does not match) so the reader knows they did not misread.

## Step 2: Interactive reader page
Build one self-contained HTML page (index.html plus figure PNGs). Keep content in data objects so later sessions can reuse the page code: glossary `G`, `SECTIONS` (with `quiz` per block), figure and table data, `PAPER` summary, `CRIT`, `PARTNER`, `STEPS`, and the bird's-eye and figures-first HTML. Use a new localStorage key per paper, wrapped in try/catch. If the reader has a page from an earlier session, read it (`read_artifact` or `list_files`/`read_file`) and reuse its structure, CSS tokens and JavaScript.

The page has (drop any part tied to a tool the reader did not choose):
- A sticky top bar with the paper title, a goal chip, and Glossary and Ask buttons. No timer unless the reader asked for one.
- A steps bar with minutes: Plan → Bird's-eye → Figures first → Block 1 → Block 2 → Close. Optional sections stay reachable from the reading map (dashed, labeled optional).
- **Plan:** the goal, a "what I already know" box, the tools or experiment of the day, and how to use the page.
- **Sections:** key-terms-first card ("I know it" / "New to me"; collapses after starting). One chunk at a time, with numbered dots ("?" for the guess card) and a "show all" toggle. Plain English hidden by default. Translator boxes with need-this/skip-safe badges. Figures on a white panel.
- **One line per chunk:** a small "In one line, what did this part say?" box on every chunk, filled before Plain English is opened.
- **Skipped-chunk check** at the end of each block: lists chunks with no line, with buttons to jump to them or "I skip these on purpose".
- **Mini quiz** (2 questions) at the end of each block, answers and explanations shown after choosing.
- **Explain it back:** textarea, confidence rating 1–5, "Check my explanation" (asks Claude, which checks for specific parts, not only the general idea), and "Show a model answer".
- **Highlight to ask** and a **glossary drawer** with search and a "My new words" list.
- **Close:** your guesses vs. the paper (with a 1–5 "how close" rating), the explain-back (or discussion questions for a discussion goal), the discussion partner, reflection chips listing the tools, a **separate 1–5 rating for each tool being tested**, a "next time" line, and **Copy session notes** (clipboard with a textarea fallback). The notes include figure guesses, result guesses, one-line-per-chunk answers, chunks with no line, mini-quiz scores on the first try, explain-backs with confidence, the partner transcript, new words, ratings and the "next time" line.
- **Discussion partner:** the reader picks a side ("Claude doubts the paper, you defend it" or "Claude defends the paper, you critique it"). A fixed first message from Claude, then a chat. Each call sends the message history to `sample` (`modelTier: "default"`), starting with a setup message: the reader style (from the profile), the paper summary, the `CRIT` list, the side, "max 70 words, respond to what they said, grant good points, push back with one new point, end with one question". After 4 replies, Claude gives feedback instead: strongest point, one point to add, one sentence to say in class.
- Asking Claude uses the `sample` capability: `claude.use("sample")`, called lazily on click, `modelTier: "quick"` for Ask and checks. Each prompt includes the reader-style instructions, a compact paper summary (about 300 words, with key numbers) and the current chunk. If unavailable, fall back to "paste your question in the chat".
- Atkinson Hyperlegible, about 18px with 1.65 line height, a reading column about 66ch wide. Light and dark themes.

Publish with `publish_files` (index.html plus figure PNGs), then `declare_capabilities` with `{"sample": {}}`. Before publishing, check the script syntax and take at most one headless screenshot.

## Step 3: Hand off (short message, simple English)
- What the paper is about in 2–3 sentences (spoiler-free if results are guessed).
- The session plan with minutes.
- Any design choice the reader should know (e.g., why the results table is locked).
- What to do at the end: copy the notes and paste them in chat.
- One tip for the hardest part of this paper.

## Step 4: After the reader pastes session notes
1. Feedback, warm and specific:
   - Figure and result guesses: what was right (even partly), and whether a figure led them off track.
   - Each explain-back: what is right, one precise fix, a stronger version. Compare confidence with accuracy (calibration).
   - The partner chat: the good points they found, plus one or two points from the paper they could still raise.
2. Answer any question in their notes or "next time" line directly. If an optional section matters for their goal, give it in 3 sentences.
3. If they asked about the same thing more than once, explain it again more clearly and ask whether the Ask feature failed.
4. Update the reader's protocol doc: `project_read` it, then `project_write` the full updated document: a new experiment-log row (each tool's rating, quiz scores, calibration, skips), changed defaults and preferences, glossary additions, and the next experiment. Without a Project, give an updated "Reader profile" block to paste next time. If the owner's `reader-log.md` should change (new defaults, a new experiment result), offer to update it; the skill's files are read-only during a session, so the update goes out as a repackaged skill.
5. If their feedback changes how this skill should work, offer to update the skill (propose_skills, improvement).
6. End with one next step.

## Experiments (each reader's results live in their protocol doc)
Treat each tool as a small experiment for this reader. Start from the tools they chose, rate each one separately, keep what scores 4–5, and drop or change what scores low. Suggest one new experiment per session at most, for example:
- Key terms first vs. not, for technical papers and for essays.
- One line per chunk vs. an explain-back per section.
- Methods before results with a guess card vs. reading in order.
- For a discussion goal: one explain-back at the end vs. one per block, or the partner in the other role.

## Principles
- Don't label the reader with a "learning style" (weak evidence). Diagnose habits and friction, then test strategies as small experiments, and rate each tool separately when several are tested together.
- Remove friction before it happens. Give small wins often. Make every skip a conscious choice.
- Keep reading time under the reader's chosen length (default 30 minutes). Do not make the reader feel the paper is unfinished: put the rest in an optional list and offer a short summary.
