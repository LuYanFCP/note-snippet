---
title: "My 2026"
title_zh: "我的2026"
source_hash: "a92e08411ed2777bec504b5776b62e623a2ba51489134969ef63831e9e13e3c5"
model: "deepseek-chat"
cache_version: 1
translated_at: "2026-12-31T09:38:05Z"
issue_number: 38
translated_blocks: 9
---

> xintao says the moment he opens the WordPress editor, the words start pouring out. My brother says the moment he opens a GitHub issue, the words start pouring out for him too. It wasn't until I was chatting with my wife that I realized today is 1024, so I got excited and opened a GitHub issue to see if the words would pour out for me too. Turns out I have plenty of words, but "pouring out" is a stretch — bad writing is just bad writing. And then... this 1024 retrospective got dragged out by me into a year-end retrospective.

## The Programmer Fading Away

I haven't really written code the old-fashioned way for over a year now. I still remember switching completely from Cursor to ClaudeCode at the beginning of last July. At the time I felt it was just too strong — it could write a whole project, and although it didn't handle the details all that well, it was more than good enough to use, far better than Cursor's earlier tab + partial code edits. The arrival of ClaudeCode also completely changed my development habits. Before, I'd type a code-change request into Cursor, Cursor would give me a diff, and then I'd go to the code page to check and polish it by hand. After CC showed up, it's more that I state some simple requirements, it implements them and hands me a whole PR-level chunk of code, and then I review it. ClaudeCode is also what gave me the confidence to quickly use tech stacks I was completely unfamiliar with without spending much effort learning them — writing small desktop apps, for example.

With each generation of Claude, the capability keeps getting stronger. What struck me most was the 4.5 version around October last year — that version made building small apps from scratch genuinely feasible.

Now, especially after GPT-Ada appeared, I feel like the programmer as a profession may soon disappear, or turn into something else. I used to think CodeAgents couldn't do storage — get one bit wrong and you're basically done for. Now, with formal verification added on top, that probability has dropped a lot. I used to think CodeAgents couldn't do AI Infra/optimization, but GPT-Ada's optimization results hit the current inference frameworks like a cement truck coming the wrong way down the highway while you're taking a turn.
![SemiAnalysis GPT-Ada 推理性能对比](https://raw.githubusercontent.com/LuYanFCP/note-snippet/main/static/images/issue-38/gpt-ada-inference.png)
*Note: SemiAnalysis inference performance comparison (further up and to the right is stronger; the horizontal axis is single-user speed, the vertical axis is throughput per dollar). On the same hardware, GPT-Ada leaves existing inference frameworks far behind. The magnitude of optimization it achieves effortlessly would previously have kept a team busy for a long time.*

### The desire to create has been amplified by AI, but my energy hasn't

Now that AI has gotten so capable, I've actually had more and more ideas for writing small toy tools. From last October onward, over this long stretch I've built quite a few little toys one after another, and I even wanted to reimplement a lot of the paid software I'd been using. But gradually I realized that once the initial burst of creative desire fades, what's left is an endless cleanup cost — fixing all kinds of recurring small bugs, adding new features — and all of this steadily drains my energy. Of course, that's also why many of the projects I started ended up abandoned halfway. As the title says, AI can amplify a person's desire to create, but not their energy. So later, whenever a new need came up, I leaned more toward finding paid software that's open and iterates quickly — a typical example being lody. I'd been telling yihong for a long time that I wanted to build something like raft (I remember it wasn't called that back then), managing the agents on my many dev machines through a single web page, including how to organize agents with ACP and so on. Later, feeling my energy was limited, I bounced between several open-source and closed-source tools — Orca, herdr — and finally converged on lody because of how fast bugs get fixed and how fast it's maintained. Of course, now because of security concerns, at work I mainly use droppen, written by 空想家. Although there's still a gap compared to lody, it meets the security requirement of self-deployment on the intranet; for my own development scenarios I still use lody, and I hope lody finishes end-to-end encryption sooner rather than later — I really want to switch back to lody at work.
> Maybe in this era, for a software company, new features aren't the most important thing, because they're too easy to copy. Focused updates and polish, plus not being replaced by model/Agent capabilities, may be the real core differentiator.

### A model's attention can keep growing; a human's attention can't

Another point is attention. AI has greatly expanded the boundaries of what we can do, and it's also changing how we develop: everyone has started using multiple agents in parallel to work on different requirements/codebases. The old way of working was roughly to follow a project management system and go through a codebase that had accumulated over many years, solving requirements/issues one by one. Programmers used to be more like craftsmen, polishing one thing over and over. The current way of developing is more like being a manager in Happy Farm who just harvests crops — you don't even need to plant or make a wish, you just harvest and you're done. So what's the cost? Pushing multiple pieces of work forward at once is a huge assault on a person's attention. Like a program, a person switching between different work contexts also burns a lot of energy. I used to be constantly troubled by tracking agent status across multiple tasks, and it even got pretty dramatic... I tried a lot of methods, for example @xuanwo having the human poll the agents instead of letting the agents poll the human. Someone once joked that this is the best era for ADHD. But things are much better now — not because I've become ADHD too... but because I let the orchestrator agent poll all the work for me, and I just act as the boss of the crop harvesters... What solves a problem may not be a better method; it may be another mode.

### A great era for learning

I feel the biggest change LLMs have brought me is that they've drastically lowered the cost of learning. I'm an interest-driven person, someone who likes learning about things that interest me, and someone who gets joy out of that learning. Agents really do make it much easier to find books, and especially to learn from a pile of garbage material. I once wrote a Feynman-technique skill: have the Agent plan the learning process, then after I finish studying, I explain it back to the Agent, and repeat that study-and-explain loop until I've actually learned it. Here's a summary of what I learned this year:
1. I learned to hand-write CUDA kernels, and submitted a kernel-related patch to SGLang.
2. I learned the full RL training pipeline, and built a simple RL framework myself.
3. I learned a lot about circuits, and gradually came to understand why all the stuff I memorized by rote for the computer organization section of the grad school entrance exam was the way it was. (Since I didn't graduate in a CS/communications/electronics-related major, I really never studied circuits, so the first half of computer organization was torture for me back then.)
4. I bought a small FPGA board, learned to write Verilog, wrote a CPU for the `RV32I Base` instruction set, implemented the classic 5-stage pipeline, and successfully got gcc-compiled code running on this CPU. I'm also thinking about replicating the NES's CISC CPU. I hope I can get Famicom games running fully on the FPGA over the New Year holiday.

On the learning front, I also have some other hopes for LLMs. At the start of the year I hoped LLMs could change the level of education in county towns and rural areas, because I came out of a small county-town school, and the level of most teachers there is truly hard to describe. But right now LLMs don't seem to have made much headway into the classroom, even though I've already seen quite a few people build plugins [DSH-Grind](https://github.com/SenmuuuuW/dsh-Grind).
![关于县城教育与 AI 的随记](https://raw.githubusercontent.com/LuYanFCP/note-snippet/main/static/images/issue-38/county-education-note.png)

## Life

The happiest thing recently is definitely that my wife and I finally held our wedding. After 7 years together, we're finally married — and congratulations to me for marrying such a wonderful and beautiful wife. Time always flies by so fast. The two of us have been together since the start of the pandemic, and we've been through internships, graduation, job hunting, moving N times, and raising two furry kids. We've been through a lot, and I'm deeply grateful to my wife for always being by my side.

### Travel
As two homebodies, the two of us don't travel much, and on weekends we're basically still homebodies, playing games or reading books at home and such. But there were still two trips that left a fairly deep impression. One was a trip to Chengdu before we got married... I felt that life in Chengdu is just too comfortable, everyone is laid-back, especially when we went to the teahouses along the river in the afternoon — so many young people were drinking tea and chatting at three in the afternoon, which even made me, someone who has lived in Beijing year-round, a bit anxious 😰. The other was a 7-day road trip to Xinjiang; the two of us are vacation-style travelers, and every day we might not get up until 11 before leisurely heading to the scenic spots. We only went to Yining / Sayram Lake / Nalati Grassland, and the experience was excellent, because it was September, right at the tail end of the peak travel season, so none of the attractions had queues.

### Pipi & Bujuan
Not much has changed with Pipi and Bujuan. Pipi is still stuck to my wife like a little angel every day, and Bujuan is still aloof — nowhere to be found except at mealtimes. But the happiest thing this year was actually taking Pipi to get our marriage certificate photo taken, and Bujuan's hind legs have improved a bit — she can now jump onto the bed, chairs, and sofa.

![皮皮与不卷](https://raw.githubusercontent.com/LuYanFCP/note-snippet/main/static/images/issue-38/pipi-bujuan-collage.jpg)

### Anxiety disorder
My anxiety disorder doesn't seem to have improved much this year either, though I did switch medications a few times, from Bailuote to Prozac and now to desvenlafaxine succinate. Overall, though, the symptoms have eased somewhat, and I don't have as many compulsive behaviors as before.

And next year I'll be 30, time has flown by without my noticing. I hope things keep getting better in the year ahead.
