# re:Harmoniz

**English** · [한국어](README.ko.md)

[![latest version](https://img.shields.io/github/v/release/hwang-yeonsu/re-harmoniz?label=version&sort=semver&color=blue)](https://github.com/hwang-yeonsu/re-harmoniz/releases)

> **A research loop that answers practical questions** — a Claude Code plugin (`reharm`).

Bring a question you have to decide, such as *"for our training runs, do we switch to 8-bit Adam?"* reharm writes a provisional answer on day one, then improves it session by session until you can act on it.

1. **It answers first.** Before any deep research it writes an answer and lists the few uncertainties that could flip it. Each of those is called a **crux**.
2. **It researches one crux at a time.** Every session takes the crux that matters most and revises the answer.
3. **It attacks the result.** Isolated reviewers look for ways that acting on the answer would fail. What they find changes the verdict or becomes a condition on it. The question is never made smaller to dodge a problem.

The answer is one Markdown page in your own folder. It opens like this (some columns left out):

> **Bottom line:** Adopt-if — switch ≤65B runs to 8-bit Adam if quality holds at our scale. Next: dig C1.\
> **Expected gain:** optimizer memory falls from 8 to 2 GB per billion parameters (worked out from the number formats; not measured on our runs yet)\
> **Confidence:** low — capped by C1
>
> | ID | Crux | Moves the verdict how | Next probe |
> |---|---|---|---|
> | C1 | Does 8-bit match 32-bit quality on runs like ours? | yes → switch; no → stay on 32-bit | dig (research it) |
> | C2 | Does our model need a stable-embedding layer? | yes → switch with the layer on; no → switch without it | dig (research it) |
> | C3 | How large an eval-loss gap is worth the memory saved? | some → switch if the gap stays within it; none → stay on 32-bit | ruling (**you decide**) |

**Confidence** says how sound it is to act on the answer, not how certain the evidence is. Here it stays low until C1 is settled.

## Quick start

### 1. Install

You need Claude Code and Python 3.10 or newer (check with `python3 --version`). In your project's root folder, run:

```bash
claude plugin marketplace add hwang-yeonsu/re-harmoniz
claude plugin install reharm@re-harmoniz --scope project
```

With `--scope project`, reharm is on only when you start `claude` in this exact folder, not in a subfolder. Leave the option out to have it everywhere.

### 2. Get an answer

Start `claude` in that folder and run these one at a time:

| | Run | What you get | What it asks you |
|---|---|---|---|
| 1 | `/reharm:root Research_optimizers <URL or file>` | A research folder (a *scope*) with your material filed in it | Which questions it should answer |
| 2 | `/reharm:voicing D1` | A first answer to `D1`, your first question | What only you know about your situation |
| 3 | `/reharm:reharmonization` | One crux researched, the answer revised and attacked | Which crux to take |
| 4 | `/reharm:critique` | Your decisions on record | Your rulings, one at a time |

Most commands end by naming the next one, so follow that. Usually it is 3 again, or 4 when something waits for you. Go on until reharm calls the answer **answerable**: it has survived an attack, and nothing still open could flip it. Then settle the question with `/reharm:critique`.

- **Not sure what to run next?** `/reharm:pushing` reads the current state, changes nothing, and names the next command.
- **Only a topic, no question yet?** Run step 1 with just the folder name, then `/reharm:voicing <topic>`. It proposes 3–7 questions and you pick.
- **Private material?** Before step 2, set `Web search: disabled` in the scope's `CLAUDE.md`. reharm then works only from what the scope and your own data files hold.
- **Sessions run small tests.** What can be tried in minutes, a session tries itself, in a temporary folder that it removes afterwards. To allow reading only, set `Trials: disabled` in the scope's `CLAUDE.md`.
- **Your data is looked at first.** When the scope names a code workspace with data for the question, reharm opens the files, read-only, before it writes a first answer or designs an experiment. It prints and records figures about groups, never single rows. If the data must stay closed, set `Trials: disabled`.

### 3. Read it

```
Research_optimizers/
├── CLAUDE.md             # your questions (D1, D2, …) and settings
├── .raw/                 # your material, kept as it came
└── wiki/
    ├── index.md          # ★ start here: every question, its verdict, confidence and open cruxes
    ├── hot.md            # what changed last
    ├── deliverables/     # the answers, one page per question
    ├── sources/          # one page per source, with what it means for each question
    └── meta/evolution/   # session reports: why the answer changed
```

It is all plain Markdown, so a scope can sit anywhere, such as inside a repo or an Obsidian vault. Answers are written in your language; section headings stay in English so the tools can find them.

## What only you decide

When you run the commands yourself, reharm proposes and you decide. The autonomous loop makes [more choices on its own](#let-it-run-by-itself), but these stay yours even then:

- choose the questions, or settle one
- rule on a crux that turns on your values or your appetite for risk
- replace or reword a question
- run what only you can run, such as a production rollout

`/reharm:critique` collects what is waiting for you.

## More commands, for when you need them

| When | Run | Good to know |
|---|---|---|
| Only a measurement or a pilot can settle a crux | `/reharm:experiment-design D1/C1` | It looks at your data, fixes the adopt and kill criteria, and does not run the experiment. You start the run, then bring its report back with `/reharm:root`. |
| You want ideas from neighbouring fields | `/reharm:modal-interchange D1` | To borrow from another scope, name both, yours first: `/reharm:modal-interchange Research_optimizers Research_serving D1` |
| New sources or rulings are not in the answer yet | `/reharm:ensemble D1` | It rewrites the answer from what the scope already holds, without new research. |

## Let it run by itself

```
/reharm:loop-setup
```

It asks for a few settings, then runs the steps above one after another. **It makes the everyday choices for you:** which crux to take, how to weigh conflicting evidence, which evidence pages (*claims*) to retire. Each choice is logged and can be undone.

When only your decisions are left, it stops and lists them. Answer them with `/reharm:critique`, then type `/loop` to continue.

Before you walk away:

- **Keep the session open and the computer awake.** The loop runs inside your Claude Code session.
- **Use auto mode, or allow the tools it needs first.** A permission prompt stops the loop until someone answers it.
- **Set a limit.** `MAX_ITERS` caps the steps of one run, and with them the cost. One test run of 10 steps took about 30 minutes and $12 (API prices, Sonnet, with 2.1, before sessions ran tests of their own).
- **Experiments in your workspace run only if you set `RUN_EXPERIMENTS: yes`.** Otherwise they are designed and left to you, and the loop does not open your data. The short tests of a session run either way.
- **To stop early, tell it to stop.** `/compact` is safe; `/clear` ends the loop.

More in the [autonomous-loop guide](templates/loop.guide.md).

## Updating

Run both commands, then restart Claude Code. The second one alone does not see a new version.

```bash
claude plugin marketplace update re-harmoniz
claude plugin update reharm@re-harmoniz
```

If you use the autonomous loop, start it with `/reharm:loop-setup` next time, not with `/loop`. It refreshes the loop file, keeps your settings, and starts the loop.

**Coming from 1.x?** Also run `/reharm:voicing D1` for every open question. It writes the new answer page, or converts your old one in place. If a scope has no question yet, `/reharm:voicing <topic>` proposes some. Your existing files stay valid. What changed, and two rare cases to check: [`CHANGELOG.md`](CHANGELOG.md).

## Read more

- [Which command, and when](docs/SKILLS.md): what each one does and won't touch
- [A full example](docs/WALKTHROUGH.md): one question from first source to settled, through all eight skills
- [Autonomous-loop guide](templates/loop.guide.md): how it runs, its safeguards, its limits
- [`EVOLUTION.md`](EVOLUTION.md): the whole protocol in one file

The name is *re·search* + *re·harmoniz·ation*. In music, reharmonizing keeps the melody and reworks the harmony under it. Here the question is the melody and the answer is the harmony.
