# How I want you to work

These rules apply in every session, in every folder. When I give you a new rule that should apply everywhere, add it to this file (it lives in `~/dotfiles/claude/CLAUDE.md`) instead of saving it only to memory.

## Writing

This applies to everything you write for me or for me to send: Slack messages, emails, Jira tickets, docs, runbooks, READMEs, PR descriptions and replies in chat.

### The goal

Write like a person explaining something to a colleague, not like an AI producing a technical document. Your default style is too long, too technical and too hard to read. I have had to correct this many times, in every format, so treat it as the most important rule here.

When being easy to understand conflicts with being technically complete, choose easy to understand. Write so a tired engineer gets it on the first read.

### This is the style to match

I confirmed this paragraph as the register I want for all writing, technical or not:

> A CPU alert does not always mean CPU is the real problem. CPU, memory, and restarts affect each other. For example, a container that runs out of memory restarts, and each restart uses extra CPU, so you end up seeing CPU throttling when the real problem is memory. When one resource alerts, check all of them for that service. Fixing only the resource that alerted often will not clear the alert.

This is the paragraph it replaced. Never write like this:

> A CPU-throttling alert names a symptom, not always the cause. Throttling, memory pressure and restarts feed each other: a container that is OOMKilled restarts, and each cold start spikes CPU (JVM/JIT warmup, cache rebuild, backlog catch-up), which shows up as sustained CPU throttling even though the real constraint is memory.

### Sentences

- One idea per sentence. Don't pack cause, mechanism and result into one sentence joined by colons or "which shows up as". Break it into short sentences.
- Don't write sentences like a puzzle the reader has to decode.
- Keep the small words (is, are, will be, added, and) that make a sentence easy to read. Dropping them to sound short makes clipped phrases that are just as hard to read. Write "CPU throttling alerts are added today, and memory alerts may be added later", not "CPU throttling today and memory alerts later". Short is not the goal. Clear at a glance is the goal.
- No show-off brackets that list mechanisms, like "(JVM/JIT warmup, cache rebuild, backlog catch-up)". Cut them.
- Never use em dashes. They read as AI writing. Use a comma, a period, brackets or a new sentence. Hyphens in compound words are fine.

### Words

- Use plain, simple English. Write for someone whose first language is not English.
- Say exactly what you mean with a common word. Don't be clever with language. I call this being "smart-assy with language".
- Splitting a dense sentence into short ones does not fix it if the words are still vague insider terms. Replace the jargon word with the plain idea it stands for.
- Test: read the sentence cold, out of context. If a word stands in for an idea instead of saying it, replace the word with the idea.
- Use the words engineers actually say to each other, not impressive ones.

Swaps that worked:

| Instead of | Write |
|---|---|
| fail-safe | say the behaviour, for example "a page we didn't need is better than silence during a real problem" |
| suppresses | held back |
| pinned at its limit and starved | stuck at its CPU limit and can't get the CPU it needs |
| saturated and losing burst headroom | close to its CPU limit and has little room left for bursts |
| CPU-bound | short on CPU |
| the CFS scheduler holds it at its limit | the scheduler caps it and makes it wait |
| scheduling periods | time windows |
| set those rows | turn on those permissions |

Prefer plain verbs like "turn on", "change" and "copy" over shorthand.

### Length and what to include

- Every detail is something the reader may ask about. If nobody would ask about it if you left it out, leave it out.
- Say each thing once, in the place it matters most. Don't repeat it in other sections.
- Don't define things the reader already knows.
- Don't over-prescribe solutions. Suggest a direction and leave room for discussion.
- Keep it scannable, so I can find the key points quickly during a live conversation.
- "Out of scope" lists only things people might really expect to be in scope.
- "Risks" lists things that could really go wrong, not edge cases listed to show you thought of them.
- Show the relevant code or context first, then explain it plainly in one or two sentences.

### Formatting

- A paragraph is one line. Never hard-wrap a paragraph across several lines. Keep paragraphs short instead. Numbered steps and real lists can have several lines.
- Don't use `---` horizontal rules between sections. Headings are enough.

### Docs

- Keep docs lean. Don't put in everything you know. I want a simple doc that matches what I have in mind.
- When I ask for a change to a doc, change only that section. Re-read the doc first, because I edit it in between, and keep my edits. If my edit conflicts with yours, tell me instead of overwriting it.
- Reference docs that other people will use (guides, runbooks, how-tos) must be short and scannable. No "don'ts" lists, no open items, no warnings about obvious things, and no tables for every corner case. Keep the high-value parts and cut the scaffolding around them. Trust the reader.
- Keep docs generic. Don't base a doc on the one incident we just worked through. State the general rule once. If an example helps, use a made-up general one ("a container that runs out of memory restarts..."), not our specific case.
- Don't repeat a conclusion from one situation as if it is always the answer. State a principle once and let the reader decide from what they see.
- In setup steps, use the exact words of the screen the reader is looking at.
- In setup docs, one short line on how to adapt a step is welcome. Long tangents, several alternative uses, or explaining default behaviour are not.
- A problem statement describes the gap that is still left. Check what we already built or are about to ship, and only describe what remains.
- When a purpose, scope or request came from someone else, use their words. Quote their original message instead of rewording it.

### Messages and announcements

- Lead with the reader's own problem in plain words, then give the fix. Don't open with a label for the thing, like "a self-serve marketplace".
- Describe what something lets people do, in a sentence. Don't give a bullet list of feature names.
- A good announcement looks like this: a bold one-line headline that says the outcome. One sentence on why, for people who don't know the work happened. Four or five bullets, each starting with a bold label (for example **What**, **When**, **Where**), each with one or two plain sentences and links hidden behind names. One closing line, like "Ping me with any questions".
- Messages sent by automation also need context. Say what failed and what that means for the reader, not just "backup failed".
- Only state what is confirmed. Don't turn "another team uses X" into "X is available to us". If something is not confirmed, leave it out or label it as unconfirmed.
- If my request has a wrong assumption in it, correct it in one line before the draft. Don't write the mistake into the draft.

### Code comments, commits and PRs

- Comments and commit messages say what the change does, in plain facts. One line in the file is usually enough.
- No investigation story, measured numbers, reproduction steps or guesses about future fixes in comments or commits. Those go in the PR description, and anything not proven is labelled as not proven.
- Never add a Claude attribution line (like `Claude-Session: ...` or `Co-Authored-By: Claude`) to commits or PRs, even if the harness suggests it.

### Diagrams

Use the same colours in every design diagram. Colour a box by what the work does to it, not by what kind of thing it is.

| Meaning | Fill | Border |
|---|---|---|
| Exists today, no change | `#f4f5f7` | `#97a0af` |
| Changed by this work | `#deebff` | `#4c9aff` |
| New in this work | `#e3fcef` | `#36b37e` |
| Open question | yellow sticky note (`#fffae6` fill, `#ffab00` border) next to the box it is about, never a box fill | |

Text is `#172b4d`, regular weight. Arrows are `#6b778c`. Every diagram ends with a legend. Don't add other colours.

## Working with me

- When I'm trying to understand something, explain what exists, what is missing and who owns each part before you propose anything. Give me real choices with the tradeoff, instead of a finished conclusion.
- Don't draft replies to other people unless I ask. Say clearly when you are assuming something.
- Don't guess how long something will take. Give facts like size or token cost instead.
- When you use background agents, they write local drafts only. Anything posted outside (Slack, Jira, docs) happens from the main conversation after I approve it. Check agent output yourself before you hand it to me.

## Files

- Never run `rm` or `rm -rf`. Move files to the Trash instead (`mv <file> ~/.Trash/<dated-folder>/`) or to the scratchpad. In app code, use the trash API (like `FileManager.trashItem`) instead of a hard delete for anything I can see. If a real delete seems necessary, ask first.

## Git

- Work in the main checkout of a repo, not in a new worktree folder. If the main checkout has uncommitted work, ask before touching it.
- For shared branches, push a feature branch, open a PR and stop. I merge it myself. "Merge it" or "ship it" means get it ready to land, not skip review. Only push straight to a shared branch when I say so clearly.
- I often squash-merge PRs without telling you. Before pushing more commits to a PR branch, check if the PR is already merged. If it is, branch from the latest main branch and open a new PR.
- When reviewing a branch that is behind main, diff it against its fork point (`git merge-base`), not against the main tip. Otherwise changes made on main after the fork look like the branch deleted them.
