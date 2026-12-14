#set page(numbering: "1", number-align: center)
#set heading(numbering: "1.")
#set text(lang: "en", size: 11pt)
#set list(indent: 1em)
#set enum(indent: 1em)
#set par(justify: true)
#set smartquote(enabled: false)

#show link: it => text(fill: blue, underline(it))
#show ref: set text(fill: blue)
#show quote: set text(style: "italic")
#show quote: it => block(stroke: green, inset: 1em, align(left, it.body))
#show heading: set block(above: 1.4em, below: 1em)
#show raw.where(block: false): it => box(fill: rgb("#f0f0f0"), inset: (x: 2pt), radius: 2pt, it)

#import "@preview/theorion:0.6.0": *
#import cosmos.simple: *
#show: show-theorion

// ============================================================================
// Lean-style `sorry` review marker.
// Flip `show-sorry` to `false` anytime you want a clean PDF without markers.
// Search for `#sorry` in your editor and delete each one once you have reread
// and rewritten the section in your own words.
// ============================================================================
#let show-sorry = true
#let sorry = if show-sorry {
  h(0.35em)
  box(
    fill: rgb("#fff3cd"),
    stroke: 0.6pt + rgb("#d97706"),
    inset: (x: 3.5pt, y: 1pt),
    radius: 2pt,
    text(fill: rgb("#92400e"), weight: "bold", size: 0.78em, raw("sorry")),
  )
}

#show title: set align(center)
#title[Surviving Your CS PhD: A Candid Playbook]

#align(center)[
#link("https://tvn.roars.dev")[ThanhVu Nguyen] \
#link("https://roars.dev")[Roars Lab] · George Mason University
]

#quote(block: true, quotes: false)[
This guide is the blunt, unvarnished playbook for current Computer Science PhD students in the U.S.
It is a companion to my #link("https://roars.dev/phd-cs-us/demystify.pdf")[PhD Admission Demystify] book, #link("https://roars.dev/phd-cs-us/advising.pdf")[ROARS Lab Advising Guide], and #link("https://roars.dev/phd-cs-us/tenure-track-guide.pdf")[Tenure-Track Faculty Guide].
Overly polite academic advice that tries to please everyone usually ends up generic and useless, so I will tell you what I actually think---even when it is uncomfortable or opinionated.
Take it with a grain of salt: my view comes from being a PhD student at UNM (with a rocky start before finishing with Stephanie Forrest and Deepak Kapur), a postdoc at UMD, and now a tenured, hands-off CS professor at GMU working in SE, PL, Formal Methods, and ML Verification. Your advisor and subfield may operate differently. #sorry
]

#{
  show outline.entry.where(level: 1): set block(above: 0.65em)
  show outline.entry.where(level: 2): set block(above: 0.35em)
  set text(size: 9.8pt)
  outline(depth: 2)
}

#pagebreak()

#heading(numbering: none)[Before You Start: What a CS PhD Actually Is]

Getting admitted into a CS PhD program is hard, so first of all, congratulations on getting in. That said, admissions was the straightforward part: fixed deadlines, a checklist of documents, and a clean yes-or-no decision. #sorry

The PhD itself is much messier. In undergrad and most MS programs, you learn things other people already solved, with syllabi, grading rubrics, and week-long homework problems that have known answers. In a PhD, you are training to become a researcher who produces #strong[new] knowledge. Nobody has the answer, your advisor often isn't even sure the problem can be solved, and the milestones---if there are any---are vague. As Matt Might's #link("https://matt.might.net/articles/phd-school-in-pictures/")[Illustrated Guide to a PhD] puts it, your job is to push one tiny bump into the boundary of human knowledge. #sorry

Know the real numbers before you start: NSF and CRA data put the median time-to-degree in computing closer to #strong[6--7+ years] (5 years is doable, just not the norm), and roughly a third of STEM PhD students never finish---usually not because they aren't smart enough, but because they can't adapt to unstructured, self-directed research or stay stuck with a bad advisor fit. #sorry

Here is the first undergrad habit you must kill on day one: #sorry

#caution-block[
  #strong[No one cares about your PhD GPA!]
  When you apply for research internships, postdocs, industry research labs, or faculty jobs, nobody compares a 3.95 against a 3.60---they look at your papers, code/tools, recommendation letters, and talk.
  Obviously don't fail classes and trigger academic probation (check your department's minimum grade bar in Week 1).
  Beyond that, #strong[do not hide in coursework]. In my own lab, if a PhD student brags about a 4.0 GPA while making zero research progress, I take it as a red flag that they are hiding in familiar classwork because research feels uncertain.
  Use courses practically: turn seminar projects into research, meet future committee members, and audit once your required credits are done. #sorry
]

Roughly speaking, your PhD follows a simple arc: #strong[Years 1--2] are for finishing core coursework, passing quals, confirming advisor fit, and shipping your first paper submission; #strong[Years 3--4] are for owning your own problem, publishing first-author papers at top venues, passing your proposal/candidacy, and doing internships; #strong[Years 5+] are for publishing independently without heavy advisor rewrites, finishing your dissertation, and landing your next job. #sorry

Before research swallows your calendar, spend two hours in Month 1 reading your #strong[Graduate Handbook] once (quals deadlines, credit rules, mandatory student fees, summer funding, leave-of-absence and ombuds policies). Do not rely on hallway rumors from older students---policies change. #sorry

#pagebreak()

= Your Advisor and Lab Life <sec:advisor>

Ask PhD graduates what mattered most during their degree and almost everyone gives the same answer: #strong[their advisor]---not the university ranking, the stipend, or the city. Your advisor shapes your research direction, pays your GRA, edits your early papers, connects you with collaborators, signs your dissertation, and writes your primary job-market letter. Stop treating that relationship passively and manage it deliberately. #sorry

== Know Your Advisor's Style and Manage Up

Most professors don't write an advising guide spelling out how they operate. Pay attention in Semester 1 to where yours sits: #strong[hands-on vs. hands-off], #strong[pre-tenure vs. tenured] (junior faculty are often very responsive but carry tenure pressure; tenured faculty have more freedom to take risks but may be swamped with committees), #strong[funding source] (NSF grants and industry gifts give broad freedom; DoD/industry #emph[contracts] come with milestones and deliverable reports), and #strong[sole advisor vs. co-advising] (co-advising worked for my own PhD, but it can turn into a tug-of-war if two advisors disagree). #sorry

Have an explicit expectation-setting conversation in your first semester: communication channel (Discord/Slack vs. email), meeting cadence, expected publication pace, authorship norms, internship timing, and the single most revealing question you can ask early: #emph["How do you know when one of your students is ready to graduate?"] #sorry

Now here is the blunt truth most new students don't realize until Year 2: #strong[professors do not spend equal time with all their students.] That isn't personal favoritism; it is how limited time works when someone is juggling classes, grants, reviewing, committees, and family. Attention follows momentum. Make it easy for your advisor to get excited about your work: #sorry

- #strong[Show results, not just talk.] Never walk into a 1:1 saying, #emph["I read some papers, what should I do next?"] Bring concrete numbers: #emph["I tried X and Y. X failed because of Z. Y beat the baseline by 12% on three benchmarks. Next week I plan to try W---sound reasonable?"] #sorry
- #strong[Send a short update before meetings.] Even three bullets on Discord/Slack the night before turns a meandering chat into a real technical discussion. #sorry
- #strong[Follow up relentlessly.] Professors forget things constantly. If your advisor promised to read Section 3 by Friday and didn't, send a direct Monday reminder. You are helping them, not annoying them. #sorry
- #strong[Keep commitments and say "no" early.] If you can't finish all experiments by Friday, say upfront what you #emph[can] finish. Saying yes and disappearing breaks trust fast. #sorry

== Pitching Secret Ideas and Disagreeing

Students---especially from hierarchical academic cultures---often assume they must agree with everything their advisor says. Don't. Advisors are wrong all the time; you are much closer to the code, data, and edge cases than we are. #sorry

#tip-block[
  #strong[The prototype-first rule:] If you have a wild side idea completely different from your main project, #strong[do not] pitch it to your advisor with zero evidence---they will probably shoot it down. Keep moving on your main project, quietly build a small prototype on the side, and come back with concrete results. Similarly, when you disagree with your advisor (they want #emph[X], you think #emph[Y] is better), don't just argue and don't silently ignore #emph[X]---run #strong[both] #emph[X] and #emph[Y] and show both results. (Just don't burn thousands of dollars of shared GPU compute on a secret project without asking.) #sorry
]

== Labmates, Sanity, and Switching Advisors

Your advisor is good for high-level framing and direction; #strong[your labmates are your real daily mentors]. They know why the cluster throws a weird CUDA error at 2 AM, how to read your advisor's feedback, and which scripts actually work. Speak up in weekly lab meetings (we run quick 5-minute SCRUM-style status updates where everyone talks, followed by a whiteboard deep dive), help review each other's drafts, and show up in person enough to build real friendships. Labs are not zero-sum. #sorry

Work-life balance in CS research is bursty, not a neat 9-to-5. Right before a major conference deadline, you will work intense, late hours. Outside deadlines, academia gives you huge flexibility---take real, guilt-free breaks (in my lab, if you feel lazy after a deadline and want a few days off, take them and don't even tell me!). Avoid "fake work" where you sit exhausted at your desk for 11 hours refreshing social media and tweaking LaTeX margins, getting neither research nor rest. Have a life outside the PhD so your entire mood doesn't hinge on Reviewer \#2, and use campus counseling early if burnout or anxiety hits hard. #sorry

Finally, #strong[switching advisors is normal---not a shameful secret.] It almost happened to me during my PhD, and several great students in my lab switched to me from other advisors. Good reasons to switch: your research interests genuinely shifted outside your advisor's area, irreconcilable advising-style mismatch, broken funding promises, or toxic/abusive behavior. Don't switch over one rough week before having an honest conversation (unless there is abuse---then go straight to your Graduate Program Director, Chair, or ombuds). To switch cleanly: #sorry

+ #strong[Scout quietly first.] Take a class or chat informally with 2--3 potential advisors and confirm both interest and a funding plan (GRA or GTA). #sorry
+ #strong[Loop in your Graduate Program Director.] Handling advisor transitions is literally part of their job. #sorry
+ #strong[Frame it around research fit and leave clean repos.] Agree in writing on authorship for in-progress papers, document your code, and skip personal blame. Good faculty don't hold grudges over honest switches. #sorry

= Doing Research: Break Something First <sec:research>

When new PhD students start a project, they usually want to spend Semester 1 taking extra background courses and reading 50 papers so they feel "ready." That almost always backfires. #sorry

== The Reading Trap and the Chess Club Rule

Spending months reading polished papers before touching code or proofs does three bad things: (1) polished PDFs hide all the dead ends and fragile hacks, triggering massive imposter syndrome; (2) nothing sticks until you have wrestled with the problem yourself; and (3) organizing Zotero folders feels like progress while months pass with zero experiments. #sorry

I apply the same rule to research that my wife and I use in the elementary-school chess club we run: #strong[play first, study openings later.] Beginners don't memorize opening theory on day one---they play lots of games, lose a lot, and then start winning. Only once they care do they study openings. Research works the same way: read #emph[one or two] core papers, clone the best existing tool, run it, break it, and if helpful #strong[reimplement the core loop from scratch] (for theory, look for gaps in proofs or try formalizing them in Lean 4). Once you hit the real limitations yourself, you will read the literature critically without the "wow" intimidation factor. #sorry

When you #emph[do] read papers, stop reading linearly from Page 1 to Page 12. Use Keshav's #link("https://web.stanford.edu/class/cs245/readings/how-to-read-a-paper.pdf")[Three-Pass Method]: Pass 1 (5--10 min: title, abstract, intro, figures, conclusion---stop here for most papers!), Pass 2 (30--60 min: method and evaluation flaws), and Pass 3 (2--4 hours: only for the 5--10 papers closest to your own). Keep a dead-simple 4-line note per paper (core idea, why it works, main limitation, relation to your work). And stop drowning in daily arXiv firehoses: follow 10--15 strong labs, skim titles once a week, and ignore social-media hype threads for 30 days. #sorry

Note also that #strong[90% of academic codebases are ugly] (written at 3 AM before a deadline). Dissect them like a debugger: get one tiny input running end-to-end, trace the core loop, hunt for undocumented magic constants (`eps = 1e-4`, `if bench == "foo"`), and reimplement the clean 50-line core yourself. #sorry

== Pick Hard Problems and Know When to Pivot

In Year 1, take the starter project your advisor hands you so you learn the tools and ship an early paper. By Year 3, you need to own your own line of work and develop #strong[research taste]. Before sinking six months into an idea, run Richard Hamming's blunt filter: #emph["If this works completely, will anyone care?"] If the best-case headline is "+0.8% on a toy benchmark by combining Trick A with Twist B," kill it now. Pick problems where you have a real advantage (clever algorithms or formalism beat trying to out-compute Big Tech with 4 university GPUs), where success is measurable, and where you actually want to build tools that beat the best competitors in the world (like our #link("https://code.roars.dev/neuralsat")[NeuralSAT] tool in neural network verification competitions). #sorry

Every project hits weeks where nothing works. Guard against dead ends by testing on a tiny 10-line toy example first, setting short check-in deadlines ("if no minimal prototype works in 3 weeks, re-evaluate"), separating fixable bugs from broken core assumptions, and refusing to let sunk-cost pride trap you. I worked on program repair for years, eventually crossed it out, and moved on to DNN verification and Lean 4. Good researchers pivot when a direction stops paying off. #sorry

== Evaluations, Engineering, and Not Fearing Scoops

Most CS papers aren't rejected because the core idea is terrible---they are rejected because the evaluation doesn't prove it works. Keep your experiments bulletproof: #sorry

- #strong[Use standard community benchmarks] first, then add harder ones on top. Never tune heuristics specifically for your test set. #sorry
- #strong[Run fair baselines yourself] on the exact same machine, timeout, and memory cap---using the authors' recommended flags. Always include a "stupidly simple" baseline (random search, greedy heuristic, plain off-the-shelf solver); you'd be shocked how often simple beats complicated. #sorry
- #strong[Report variance, timeouts, ablations, and failures.] Run multiple seeds for stochastic methods, state exact hardware and timeouts, ablate each component of your system to prove it actually pulls its weight, and show 2--3 honest failure cases. #sorry
- #strong[Use good-enough engineering and cluster etiquette.] Put everything in Git from Day 1, generate tables/plots from scripts (never hand-copy numbers), log git commits and seeds, learn basic shell tooling (`tmux`, `ssh`, Docker/uv), never run jobs on login nodes, test on 1 benchmark before launching a 48-hour sweep across all lab GPUs, and clean up dead checkpoints so you don't fill shared disk at 3 AM. #sorry

And #strong[stop being paranoid about getting scooped.] Hiding your "secret sauce" in private repos for years hurts you far more than it helps. In my lab, we open-source everything at #link("https://code.roars.dev")[code.roars.dev]---even ongoing work---and help direct competitors run our tools. Ideas are cheap; execution is everything. If someone builds on your open code, enjoy the citations; if you sit on an idea for two years and someone else ships it first, that's on you. (Obviously follow IRB, proprietary-data, or strict double-blind rules when they apply, then open-source as soon as you can.) On #strong[Artifact Evaluation (AE)]: cleaning up your Docker/scripts is great hygiene, though in practice AE can be frustrating when reviewers lack your GPU hardware---if required, include a fast 15-minute "kick-the-tires" script and remember that actually answering GitHub Issues matters more than grabbing a badge and abandoning the repo. #sorry

= Using AI and LLMs Without Losing Your Brain <sec:ai>

Ignoring AI tools in CS research today makes no sense, and blindly trusting their output is even worse. I use AI tools extensively---I "vibe-coded" projects like #link("https://cspicks.roars.dev")[CSPicks] and #link("https://vietprofs.roars.dev")[VietProfs] that wouldn't exist without them---and I expect my students to use AI to eliminate tedious scaffolding (log parsers, plotting scripts, benchmark harnesses, web demos). #sorry

The rule is simple: #strong[you are 100% responsible for understanding, testing, and standing behind everything with your name on it.] I don't care if you read every line of generated plotting boilerplate; I #emph[do] care if you can't explain your own algorithm, shipped subtle bugs or data leakage, or handed me glossy LLM prose you didn't bother rewriting. #sorry

- #strong[Iterate and verify code/proofs.] Getting CSPicks and VietProfs right still took hundreds of iterations. Assume AI code has subtle bugs until proven otherwise with unit tests, differential testing, and toy sanity checks---and whenever possible, verify formally in a proof assistant like Lean 4 so a machine checks correctness instead of human (or LLM) eyeballs. #sorry
- #strong[Use the `sorry` workflow for writing.] Experienced reviewers spot raw ChatGPT/Claude prose immediately ("In the rapidly evolving landscape of...", "delve into", "holistic paradigm"). Use AI to break writer's block or fix grammar, then immediately put `sorry` after every AI-drafted paragraph and #strong[do not delete `sorry`] until you've verified every claim, cut the fluff, and rewritten it in your own plain voice. #sorry
- #strong[Take deliberate "AI retreats."] Heavy AI use can quietly atrophy your own technical muscle. Carve out AI-free blocks to read printed papers with a pen, write in a plain editor without autocomplete, and wrestle with a new language or proof by hand. #sorry
- #strong[Know the hard ethical and lab rules.] Check each venue's AI policy. #strong[Never] ship hallucinated citations (verify every BibTeX entry on DBLP), #strong[never] paste confidential papers you are reviewing into public LLMs, disclose AI use when required, and if your advisor is anti-AI, ask directly what they allow rather than hiding it. #sorry

= Papers, Authorship, and Rebuttals <sec:papers>

Good research buried in sloppy writing gets rejected every conference cycle. Writing isn't packaging you slap on five days before the deadline---it is how you find out whether your ideas actually hold up. #sorry

== Write Early and Win the First Two Pages

Follow Jason Eisner's #link("https://www.cs.jhu.edu/~jason/advice/write-the-paper-first.html")[Write the Paper First]: draft your title, abstract, introduction, motivating example, and skeleton tables (with `TBD`s) weeks before the deadline. Fuzzy ideas show up immediately, and outlining the Evaluation tells you which experiments you actually need instead of wasting weeks on irrelevant benchmarks. #sorry

Assume your reviewer is a smart CS professor #emph[outside] your tiny niche, reading your PDF late Sunday night with 9 other papers in their queue. Most reviewers form their gut decision by Page 2: #sorry

- #strong[Title & Abstract:] Zero filler ("software bugs cost billions..."). State the exact bottleneck, your key idea, and concrete headline numbers. Reviewers bid using only your title and abstract. #sorry
- #strong[Introduction (4 beats):] (1) What problem and why it matters; (2) specifically why prior work breaks; (3) your core insight; (4) concrete contributions and headline results. #sorry
- #strong[Motivating Example & Core Method:] Put one small, concrete example right after the Intro showing prior work failing and yours working. Give plain-English intuition #emph[before] dropping walls of Greek letters and inference rules. #sorry
- #strong[Avoid the classic paper killers:] Never overclaim ("solves AI safety"), don't bury your best result on Page 9, fix tiny illegible plot fonts, and don't trash-talk related work (those authors are probably reviewing your paper). #sorry
- #strong[Don't get desk-rejected at 11:55 PM:] Freeze numbers at T-2 weeks, verify every BibTeX entry against DBLP, audit double-blind anonymity (author names, personal GitHub links, acknowledgments, PDF metadata, "In our previous work..."), check strict page limits, and upload a complete draft at least 6 hours early before submission servers crash. #sorry

Don't get discouraged when your advisor heavily rewrites your first paper draft---that is how you learn the craft. Steady 60--90 minute daily writing blocks beat waiting for a mythic free weekend, and learn LaTeX early even if you prefer Typst for notes. #sorry

== Authorship Credit and Research Integrity

Academic currency is authorship credit, which determines fellowships, internships, and faculty jobs. Authorship is often left unspoken and causes bitter disputes (or silent resentment). Know your subfield's norm: in most CS areas (SE, PL, Systems, AI/ML, Security, HCI), order is contribution-based (#strong[first author] = student who drove the project, built the system/proofs, and wrote most of the paper; #strong[middle authors] = contributed meaningful pieces; #strong[last author] = senior advisor/PI; `*` = genuine equal split). In Theoretical CS, order is strictly alphabetical by last name. #sorry

People often complain: #emph["If someone contributed only a little to my paper, do they really deserve co-authorship?"] Here is my lab's rule: "little" is subjective. We don't hand out gift authorship to pad CVs, #strong[but if you did 90% of the work, got stuck on the last 10%, and someone solved that 10% so the paper could ship, offer them co-authorship] (you remain first author). If we couldn't ship without that 10%, it wasn't "little." Agree on roles and author order in Week 2---not at 11 PM on submission night. #sorry

And never cross the five career-ending integrity lines: (1) #strong[fabricating or massaging results] (hiding crashes or tuning on held-out test sets), (2) #strong[plagiarism or self-plagiarism], (3) #strong[dual submission] to two peer-reviewed venues at once, (4) #strong[breaking double-blind anonymity], and (5) #strong[hiding Conflicts of Interest (COIs)]. Missing a deadline costs a few months; a retracted paper follows your name forever. #sorry

== Venues, Rebuttals, and Rejection

In CS, top-tier peer-reviewed conferences are the primary currency (track deadlines at #link("https://roars.dev/csconfs")[roars.dev/csconfs]). Target full papers at top venues, use journals (e.g., TSE, TOSEM, TOPLAS, JMLR) for mature extensions, use workshops/NIER tracks for bold early ideas, and don't hesitate to submit outside your home community when another venue fits better (our SE/FM lab submitted neural verification work to NeurIPS, CVPR, and ICML and won Spotlight/Highlight awards). One hard rule: #strong[never send half-baked "feelers"] just to "see what reviewers think." Volunteer reviewers are not your free beta-testers, and three random reviews don't represent "the community." #sorry

When reviews arrive, close the tab, vent on Discord, and wait until the next day before writing a word. Even harsh or "dumb" reviews usually contain a useful truth---treat them as #strong[bug reports] for your paper. Follow four rebuttal rules: #sorry

+ #strong[Always thank the reviewers for their time]---no exceptions, even if the review feels garbage. It's the right thing to do. #sorry
+ #strong[Skip "champion vs. defector" politics.] Trying to arm the friendly reviewer to fight the tough one usually backfires; the enthusiastic reviewer often stays silent in PC discussion, while a tough reviewer can genuinely flip if you answer their real concern solidly (that is literally how our lab flipped negative initial reviews into a unanimous CVPR'26 Highlight accept). #sorry
+ #strong[Stick to facts, concise tables, and zero defensiveness.] Never write #emph["As we clearly stated in Sec. 3.2..."]; write #emph["Thank you for flagging this; we will clarify X in Sec. 3.2 as follows..."] #sorry
+ #strong[Know when to withdraw.] If reviews are deeply negative with zero path to acceptance, withdraw cleanly, thank the reviewers, fix the real flaws, and submit elsewhere. Rejection is routine (acceptance rates are 15--25% and reviewing is noisy---our CAV'25 reject won a NeurIPS'25 Spotlight after revisions). Just never resubmit the exact same unfixed PDF; you may get the same reviewer again. #sorry

== Reviewing, Talks, Conferences, and Visibility

Around Year 2--3, say yes to #strong[sub-reviewing] for your advisor (make sure they declare you in the system and respect COIs) or joining a #strong[Shadow PC]---reading ten submissions teaches you faster than any writing guide what drives reviewers crazy. Summarize the paper fairly, note strengths, give specific weaknesses, say what would change your mind, and watch out for "junior reviewer syndrome" (trying to look thorough by nitpicking every paper to death). #sorry

For #strong[conference talks]: a 12-minute talk is not a spoken version of your 12-page paper. Its job is to explain the problem, core intuition, one running example, and one clear takeaway so people go read your paper. Cut 70% of the formulas, dump giant tables into backup slides, leave your headline result + GitHub QR code on the final slide instead of a useless "Questions?" slide, and practice out loud standing up at least three times. For posters, design for 6 feet away (under 400 words) with a crisp 2-minute pitch. #sorry

#strong[Go to conferences, small workshops, and summer schools---even if your advisor stays home.] Full disclosure: I hate traveling and would rather stay home with my kids and do research, so I mostly send my students. Don't sit silently in the back row for three days: email 2--3 people ahead for 15-minute coffees, spend real time at poster sessions, meet fellow PhD students (your future colleagues and hiring managers, not just famous keynotes), and send short follow-ups afterward. Finally, maintain a dead-simple GitHub Pages #strong[homepage] (bio, CV, Google Scholar/ORCID/DBLP, direct PDF + working code links) and share accepted papers plainly without breathless social-media hype-bro threads. #sorry

= Milestones, Money, and Real Life <sec:milestones>

== Quals, Committee, Proposal, and Graduating

Don't let department acronyms (*Quals, RPE, Proposal, Candidacy*) intimidate you. Align your qualifying exam with real research (in my lab I generally won't send students to quals until they have a paper submitted, so nothing is throwaway work). Around Year 3--4, pick your #strong[dissertation committee] carefully with your advisor: choose people who care about your topic, avoid faculty feuds or notorious perfectionists, and always send drafts 2--3 weeks early. A good #strong[thesis proposal] is roughly #strong[70% already done and 30% concrete, low-risk finishing work]---don't promise three risky moonshots that your committee can hold you to before signing off. #sorry

Students constantly ask: #emph["How many papers do I need to graduate?"] Counts vary wildly by subfield (4--5 is typical in SE/PL/FM; 2--3 in systems; 6--10+ in ML/CV). In reality, #strong[you are ready to graduate when you know more about your topic than your advisor does and can write and publish top papers independently without heavy advisor rewrites.] Your dissertation itself is usually "staple + glue" combining your 3--5 related papers with a unifying intro, notation, and conclusion (check publisher copyright and graduate-school margin rules a month early). And relax about the defense: if your advisor lets you schedule it, you are almost certainly going to pass. #sorry

#warning-block[
  #strong[The ABD Trap: Do NOT leave for a full-time job before defending.]
  Every year, strong 5th-year students think, #emph["I'll start my industry job in June and finish writing on weekends."] Once you start full-time work, your manager doesn't care about Chapter 4, your advisor moves on to active lab students, and "weekends" drag into two miserable years---or quietly never finishing at all. Push your start date back two months and defend #strong[before] Day 1. #sorry
]

== Lab Money, TAing, and Mentoring Undergrads

Understand how lab money actually works: between your stipend, tuition remission, health insurance, and 50--60% university overhead, #strong[one PhD student costs a federal grant roughly \$75K--\$100K+ per year.] A \$500K three-year NSF grant barely supports 1 to 1.5 students! That explains why advisors care so much about grants, why summer internships stretch lab budgets, and why helping draft part of an NSF proposal in Year 3--4 is priceless training if you want a faculty job. Still, don't be shy about asking your advisor for hardware, cloud credits, or travel you genuinely need---just be specific (exact link/price + what bottleneck it unblocks), check free campus/NSF allocations first, and ask early before buying plane tickets. #sorry

Even if your department doesn't require it, #strong[TA once or twice strategically]---especially if you might want a faculty job or want to free up grant money for summer support. Time-box TA work to your contracted hours by aligning duties in Week 1, batching forum replies, and escalating persistent grade-grubbing to the instructor. Equally rewarding: #strong[mentor undergraduates in your lab] and give them real sub-problems, not busywork. In my lab I treat undergrads like PhD students: KimHao published 9 top-venue papers as an undergrad, Azan built CSPicks in his first week as a freshman, and I once hired an undergrad on the spot after seeing his open-source FOIA grade-distribution app on Reddit. #sorry

== Real Life, Visas, and When Things Go Wrong

A PhD takes 5--7 years of your real adult life. If you have a #strong[partner or kids], look up your university's graduate parental leave and dependent health-insurance costs #emph[before] you need them (dependent coverage is often not free), and tell your advisor early when major life events happen. If you are #strong[coming back from industry], adjust to the pay cut, skip the 22-year-old 2 AM lifestyle, and treat the PhD like a focused 40--45 hour professional job---your engineering and communication maturity is a massive unfair advantage. #sorry

If you are an #strong[international student on an F-1 visa], remember two traps: (1) spouses on an #strong[F-2 visa are legally prohibited from working] in the U.S. (even remotely); and (2) your #strong[I-20] keeps you legal inside the U.S., while your #strong[visa stamp] is what lets you #emph[re-enter] after traveling abroad. Renewing an expired stamp abroad in sensitive CS areas (AI, security, formal methods, robotics) can trigger Section 221(g) administrative processing and strand you for weeks or months---always get a fresh travel signature from your DSO and never schedule a risky visa renewal right before quals or defense without a backup plan. #sorry

And when something genuinely goes wrong, don't panic: #sorry

- #strong[Your advisor leaves or gets denied tenure:] Depending on your year, you can move with them (get credit/quals transfers in writing), finish remotely with a local co-chair if you're in Years 4--5, or switch to a local advisor with bridge funding from your GPD/Chair. Watch out for "absent 80/20 industry advisors" and ask bluntly how often they'll actually meet. #sorry
- #strong[You fail quals or get a Letter of Concern:] A warning letter is bureaucratic paperwork, not expulsion. Read the exact written recovery conditions, meet your advisor and GPD within 48 hours with a 90-day plan, and fix the actual root cause. #sorry
- #strong[You get scooped right before a deadline:] Read their preprint calmly---9 times out of 10 their assumptions, benchmarks, or limitations differ from yours. Check your conference's "contemporaneous work" window (many ignore preprints posted within 1--3 months), sharpen what makes yours distinct, and submit anyway. #sorry
- #strong["Mastering out" is not failure:] If you are in Year 2--3, genuinely hate open-ended research, and know you want product engineering in industry, leaving with a free, funded CS Master's is often the smartest, healthiest move. Check MS requirements quietly, line up your job, wrap up your lab code cleanly, and leave without guilt or burned bridges. #sorry

= Internships, Collaborations, and What Comes Next <sec:careers>

== External Collaborations and Internships

Two things quietly separate smooth job hunts from painful ones: #strong[external collaborations] and #strong[summer research internships]. When you apply for faculty jobs, postdocs, or top research labs, you need #strong[3--4 strong recommendation letters---and your advisor can only write one.] Class-grade letters are useless at PhD graduation. Collaborating across labs (from a conference chat, GitHub PR, or advisor intro) and interning in industry labs are how you earn deep external letters naturally. In any multi-lab project, keep one clear driver (first author), agree on roles early, loop your own advisor in, and never get stuck playing telephone if two senior professors disagree---put them on the same call. #sorry

For #strong[internships], aim for #strong[research internships] (e.g., Meta/FAIR, Google, MSR, AWS, Nvidia, national labs via ORISE/NSF INTERN) in Summers after Years 2--4 that connect to your dissertation and lead to papers. (SWE internships pay great too---just be honest about how they affect your timeline.) Apply #strong[ridiculously early] (September--November for the next summer!), don't rely on black-hole web portals alone (get referrals or cold-email specific hosts whose papers you read), and ask upfront whether interns can publish. Also apply for #strong[fellowships] (NSF GRFP, NDSEG, industry PhD fellowships) for prestige and freedom---and watch out for fellowship taxes that don't auto-withhold! For F-1 students: #strong[never] work a single hour off-campus without #strong[CPT] approved in advance by your DSO, track the 12-month full-time CPT cap (hitting 12 months kills OPT eligibility), and start #strong[OPT / 24-month STEM OPT] paperwork 90 days before graduation. #sorry

== Pick the Career You Actually Want (Not Your Advisor's)

Because your advisor is a professor, it is easy to absorb the academic-bubble myth that becoming an R1 professor is the only "real" success. Look at the CRA Taulbee numbers: #strong[more than half of North American CS PhDs go to industry] (~54% industry vs. ~39% academia). Be honest about what daily work you actually enjoy: #sorry

- #strong[R1 Tenure-Track Professor:] Unmatched long-term freedom to pick problems and mentor students, paired with intense pre-tenure grant/paper juggling, less geographic choice, and lower cash pay than Big Tech. (See my #link("https://roars.dev/phd-cs-us/tenure-track-guide.pdf")[Tenure-Track Faculty Guide] for the unfiltered version.) #sorry
- #strong[Teaching-Track / PUI Faculty:] Great fit if you loved TAing and mentoring undergrads more than chasing grants; heavier teaching loads, far less grant pressure. #sorry
- #strong[Industry Research Labs (Research / Applied Scientist):] High pay, real compute/data, no teaching or grants---just ask interviewers whether the team actually publishes and how much time is real research vs. product support, and remember re-orgs happen overnight. #sorry
- #strong[Industry Engineering, Quant, & Startups:] Top pay, fast feedback loops, geographic freedom. Even if you never touch your dissertation topic again, you use the real PhD skills: solving ambiguous hard problems independently and communicating clearly. #sorry
- #strong[Postdoc (1--2 years):] Useful launchpad if you want an R1 faculty job and need 1--2 more strong papers, a network boost, or a subfield pivot (my postdoc at UMD's PLUM lab was huge for me). Don't drift into endless back-to-back postdocs out of job-market fear. #sorry

Start preparing #strong[12--18 months early]. Faculty hiring happens in the Fall (check #link("https://cspicks.roars.dev/jobs.html")[CSPicks Faculty Jobs] and our #link("https://github.com/dynaroars/phd-cs-us/blob/main/faculty-applications.md")[Faculty Applications Guide]); industry interviews require brushing up on coding/ML design two months ahead even if you have 8 top papers. Ask letter writers 3--4 weeks early with one clean packet, talk to 3 recent alumni across tracks instead of doomscrolling forums, and remember one blunt interview rule: #strong[during campus visits or on-sites, even casual lunch and dinner chats are part of the interview]---stay sharp and respectful all day. #sorry

= Related Resources <sec:resources>

- #link("https://roars.dev/phd-cs-us/advising.pdf")[ROARS Lab Advising Guide] --- my candid Q&A on advising style, lab culture, expectations, rebuttals, and AI usage.
- #link("https://roars.dev/phd-cs-us/demystify.pdf")[PhD Admission Demystify] --- insider guide to CS PhD admissions, funding math, visas, and practical U.S. finances.
- #link("https://roars.dev/phd-cs-us/tenure-track-guide.pdf")[Tenure-Track Faculty Guide] --- the candid playbook for what comes next if you choose an R1 faculty career.
- #link("https://github.com/dynaroars/phd-cs-us/blob/main/current-students.md")[Current PhD Students Resource Index] & #link("https://github.com/dynaroars/phd-cs-us/blob/main/faculty-applications.md")[Faculty Applications Guide] --- our continuously updated companion link directories.
- #link("https://matt.might.net/articles/phd-school-in-pictures/")[The Illustrated Guide to a PhD] (Matt Might) & #link("https://karpathy.github.io/2016/09/07/phd/")[A Survival Guide to a PhD] (Andrej Karpathy) --- the best short mental models of a CS PhD.
- #link("https://www.cs.virginia.edu/~robins/YouAndYourResearch.html")[You and Your Research] (Richard Hamming) & #link("http://joschu.net/blog/opinionated-guide-ml-research.html")[An Opinionated Guide to ML Research] (John Schulman) --- mandatory reading on choosing problems and debugging research.
- #link("https://web.stanford.edu/class/cs245/readings/how-to-read-a-paper.pdf")[How to Read a Paper] (Srinivasan Keshav) & #link("https://www.cs.jhu.edu/~jason/advice/write-the-paper-first.html")[Write the Paper First] (Jason Eisner) --- the 3-pass reading method and writing as a research compass.
- #link("https://homes.cs.washington.edu/~mernst/advice/giving-talk.html")[How to Give a Technical Presentation] (Michael Ernst) & #link("https://csguides.github.io/grad-job-guide/")[CS Graduate Job and Interview Guide] (Wes Weimer et al.) --- practical guides for talks and the job market.
