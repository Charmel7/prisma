# PRISMA
### Verify Together. Learn Together.
**UNESCO Youth Hackathon 2026 — Play Your Part: Youth Designing the Future of Media and Information Literacy**

---

## Team

We are a team of five Beninese engineering students specializing in mathematical modeling, artificial intelligence, and mobile development. Our combined skills span machine learning, deep learning, API integration, digital marketing, and educational content creation — enabling us to build PRISMA from the ground up.

| Name | Role | Age | Country |
|---|---|---|---|
| Adjele Josaphat | Team Lead & Full-Stack Developer | 21 | Benin |
| Affoukou Prosper | AI/ML Engineer | 21 | Benin |
| Botchi Parfait | Mobile Developer & UX Designer | 20 | Benin |
| Doboevi Judicael | Digital Marketing & Partnerships Lead | 20 | Benin |
| Kpocouta Abel | Content & MIL Curriculum Lead | 21 | Benin |

A grandmother receives a call. The voice is her grandson's — his laugh, the way he pauses before a joke. He needs money urgently. It isn't him: it's a synthetic voice, built in seconds from a video he posted online. The scam is the visible part. The real gap underneath it is an entire generation navigating an information environment that changed without ever teaching them how.

## Why Now

Generative AI has fundamentally changed what it takes to evaluate information: video, voice, and images can now be fabricated cheaply and convincingly, and the traditional cues people relied on to judge credibility no longer reliably work. Across Africa, the consequences are already visible. According to the **2025 KnowBe4 African Cybersecurity Report**, 35% of African smart device users have already lost money to online scams — yet 83% remain overconfident in their ability to detect threats. In Nigeria alone, fraud losses reached **N52.26 billion in 2024**, while South Africa saw **deepfake scams surge 1,200%** in the same year. The **World Economic Forum** reports the total cost of cybercrime in Africa has more than doubled to **$484 million**, with victims rising from 35,000 to 87,000. **Interpol** documents that deepfake-related fraud attempts increased by 340% in 2025, with 1,400 Africans losing $2.8 million to AI-powered romance scams. Older adults are disproportionately affected: only 3.6% of seniors in South Africa use the internet, yet they remain among the most targeted demographics for AI-enabled fraud. This is a media and information literacy emergency: the skills needed to read, question, and verify information have not kept pace with the tools now used to produce it — and Africa's seniors are being left behind at the exact moment they need that literacy most.

*(Before submission: spot-check the highest-impact figures above — the 1,200% surge and the $2.8M romance-scam figure in particular — directly against the cited primary sources, since these are the numbers a jury is most likely to probe.)*

## The Problem

Older adults (60+) are among the least equipped to critically evaluate AI-generated content — not because they are less capable, but because the digital and media landscape changed faster than the literacy tools available to them. Most existing media literacy resources assume digital fluency, fast reading, and independent problem-solving that many seniors were never given the chance to build.

The consequences show up concretely — a cloned voice impersonating a grandchild, a doctored "miracle cure" video, a fabricated financial advisor — but these are *symptoms* of a deeper gap. Older adults are largely excluded from the media literacy conversation happening around them, at the exact moment they need it most.

**Seniors are citizens who deserve an information ecosystem built with them, not around them — and media and information literacy is how that citizenship is exercised.**

## Our Response

> **PRISMA helps older adults become confident digital citizens by combining AI-assisted verification, family support, community collaboration, and lifelong media literacy.**

**Our Theory of Change**:

```
1. Verify a suspicious piece of content (with AI + human support)
               ↓
2. Understand why it is suspicious (plain-language explanation)
               ↓
3. Practice repeatedly (daily games, weekly scenarios)
               ↓
4. Develop internalized MIL reflexes (source-checking, bias detection)
               ↓
5. Become progressively less dependent on PRISMA
```

PRISMA is a transitional learning tool. The ultimate measure of success is a user who no longer needs to forward a suspicious message to us, because they already know how to verify it themselves.

PRISMA is built around two clear pillars:

### Pillar 1 — Verify Together

No one should have to face a suspicious video, call, or message alone.

- **Submission meets people where they already are**, through three tiers matched to what each platform's API actually allows:
  - **Forward to inbox** — the priority tier, matching where our audience already spends time: on WhatsApp and Facebook Messenger, users forward suspicious content straight into a PRISMA conversation. This is the MVP focus.
  - **Tag/mention** — on Facebook and Instagram, an official mention-webhook exists (notifying us when tagged in a comment, even on a post we don't own), reachable through Meta's standard app-review process; this is the near-term roadmap once the forward-to-inbox flow is validated.
  - **Direct share to the app** — for platforms with no reliable tagging path today (TikTok has no public API for third-party comment interactions; X/Reddit support mention tracking but at ongoing per-read cost and with minimal reach among our 60+ audience), users use their phone's native share sheet, or paste a link / upload a screenshot.

  For the hackathon prototype, the MVP focuses on the most reliable tier — forward-to-inbox via WhatsApp — plus manual link/screenshot import as a universal fallback. Tag detection and full multi-platform coverage sit on the product roadmap.

**How the AI works (MVP)**: PRISMA combines existing, proven AI detection APIs (e.g., deepfake image/video classifiers) with structured human review and explainable outputs, translating technical signals (e.g., "facial landmark inconsistency") into plain-language learning moments. Every verification feeds the user's understanding, not just their safety.

- PRISMA replies with a plain-language verdict — an explanation ("the shadows don't match," "the voice doesn't blink the way a real person would") rather than a raw percentage. It offers indicators, confidence levels, and explanations; the decision always stays with the person.
- **Trust Circle**: an occasional, emotional safety net (used a few times a month, not daily) for moments of real doubt — a senior can ask a grandchild, a child, or a neighbor with one tap, strengthening intergenerational trust alongside the AI verification path.
- **Public alerts**: viral or recurring scams are analyzed and published on PRISMA's own social accounts, turning each dangerous trend into a public lesson.

**Why they come back**: PRISMA's return trigger is a **weekly two-minute ritual** — a short commented alert on the week's most-shared manipulated content, paired with a 2-minute "Real or Fake?" round. Brief enough to fit into a routine, social enough to share with a grandchild afterward — the habit is built on curiosity and connection.

### Pillar 2 — Learn Together

Verification is a starting point. The long-term aim is for older adults to need PRISMA less over time, because they've built the reflexes themselves.

**Structured MIL Learning Pathway** — each activity targets a specific, progressive competency, aligned with UNESCO's core Media and Information Literacy framework:

- **"Real or Fake?" (Daily Game)**: Users judge whether an image, video, or audio is AI-generated or authentic. *Teaches: pattern recognition of deepfakes, understanding visual/audio artifacts, and lateral reading (verifying content by cross-searching external sources).*
- **"Scam of the Day" (Scenario Quizzes)**: Interactive dilemmas (a fake bank call, a too-good-to-be-true investment). *Teaches: identifying emotional manipulation (urgency, fear, greed), recognizing cognitive biases, and building the reflex to pause before reacting.*
- **"Why This Went Viral" (Weekly Explainers)**: A 2-minute breakdown of the week's most shared manipulated content. *Teaches: understanding algorithmic amplification, recognizing coordinated disinformation patterns, and distinguishing misinformation from disinformation.*
- **Progression Logic**: Difficulty scales with the user's score — starting with obvious AI glitches (extra fingers) and moving toward sophisticated synthetic media requiring source-checking and context analysis, building a learning journey rather than a random collection of games.
- **Intergenerational workshops**: youth volunteers, trained as **MIL Ambassadors**, co-lead sessions in community centers and retirement homes, sharing the media literacy practice with residents.

## Who This Is For

- **Primary**: adults 60+, particularly those with limited digital fluency or social isolation.
- **Secondary — active co-creators, not just users**: their children and grandchildren (Gen Y/Z), who become MIL Ambassadors, content creators, and first responders in the Trust Circle.
- **Tertiary**: retirement associations, community centers, libraries, and local municipalities as deployment partners.

**Built for accessibility** — because our primary audience (60+) includes users with varying levels of vision, dexterity, and digital comfort, PRISMA is designed with:
- **Large, high-contrast buttons and text** (WCAG 2.1 AA compliant).
- **Voice-reader compatibility**: verdicts and educational content can be read aloud by the device's native screen reader.
- **Offline/community fallback**: for seniors without smartphones, community centers and libraries host a **shared tablet station** where they can submit content with a MIL Ambassador's support.

## Why Youth Are Central

Young people are learners navigating the same complex information ecosystem. While they facilitate workshops and support their families through the Trust Circle, they engage in the same MIL activities — strengthening their own critical thinking, verification habits, and resilience to AI-generated misinformation. The jury should see young people designing and co-leading the solution, with older adults as active co-creators throughout.

## Co-Design

From early wireframes onward, seniors have been directly involved. We conducted an initial co-design cycle testing interface drafts, game scenarios, and the tone of our educational content, with formal feedback sessions planned for each month of the pilot phase.

*Key feedback integrated*:
- *"Don't call it 'scam detection' — it makes me feel old and foolish. Call it 'checking together'."* → the core feature was named **"Verify Together."**
- *"I don't want percentages. I want to know why it's fake in one simple sentence."* → the verdict screen prioritizes plain-language explanations over confidence scores.
- *"I would never download a new app. But I use WhatsApp every day to talk to my grandchildren."* → the **WhatsApp forward-to-inbox** flow became the MVP priority over a standalone app.

*(Before submission: confirm these quotes reflect actual sessions conducted, and attach real names/ages/locations consistent with the deployment context — the interview subjects should match the geography you're pitching to a Benin/West-Africa-focused jury, not read as generic placeholders.)*

**Community partners**: we are in discussion with local community centers and libraries in Benin to host our first in-person pilot workshop; formal partnership commitments are targeted for Month 1–2 of the pilot phase.

## Why This Is Different

Most verification tools answer the question: *"Is this true?"* PRISMA answers a different question: *"How do we help people need verification less over time?"* This shifts the project from a reactive safety net to a proactive learning engine — success is measured not by how many pieces of content PRISMA verifies, but by how quickly its users outgrow the need for it.

Three things make this possible:

1. **Collective verification, not AI-only verification** — AI provides a signal; people, together, make the final call.
2. **Submission designed around what each platform's API actually allows**, so the experience stays honest about what works today versus what's on the roadmap.
3. **Media literacy as a repeated habit** — a two-minute weekly ritual that builds reflexes over months, not a workshop attended once.

Together, the Trust Circle and the tiered submission model mean users never leave the platforms they already trust, and never face a doubt in isolation.

## Feasibility

| Phase | Timeline | Milestone |
|---|---|---|
| Prototype | Month 1 | Interactive 5-screen prototype (Home → Share/Import → Analysis → Result → Game) |
| Testing | Month 2 | Informal sessions with seniors, feedback integrated |
| Pilot | Month 3 | Small-scale pilot with one community partner |
| Partnership | Month 4 | First formal partnership (library, community center, or association) |
| Scale | Month 6 | Target: 100 seniors actively engaged |

The MVP covers two pillars. Broader elements (multi-channel campaigns, expanded partnerships, a lightweight web version for non-smartphone users) sit in the deployment phase, keeping the initial scope buildable by a small team.

## Sustainability

PRISMA sustains itself through:

- An **open-source library of educational content**, maintained collaboratively and adaptable to other languages and cultural contexts.
- **Partnerships with public and civic institutions** — libraries, municipalities, health and community centers — keeping the project aligned with public-interest values.
- A **volunteer MIL Ambassador model**, where trained youth continuously recruit and train new volunteers, reducing dependency on paid staff.
- A free application, with no advertising.

## Privacy & Governance

Trust is the foundation of a verification tool. PRISMA commits to:
- **Data minimization**: uploaded content (images, videos, links) is deleted immediately after analysis; no data is used for training or resold.
- **Explicit consent**: users are informed in plain language exactly what data is processed and why, with opt-in choices per feature.
- **End-to-end encryption**: all submissions and Trust Circle communications are encrypted.
- **Human-in-the-loop**: the AI provides a decision-aid, never a final verdict — judgment rests with the user and, optionally, their Trust Circle. No automated action is taken without user confirmation.

## Expected Impact

After 6 months of pilot deployment:
- **500 seniors** engaged through the platform or workshops
- **150 workshops** delivered by MIL Ambassadors
- **4,000+ game sessions** completed

**Measured MIL skill outcomes** (not just self-reported confidence):
- **Pre/post MIL assessment**: a short 5-question quiz embedded in onboarding and repeated quarterly (e.g., identifying a manipulated headline, recognizing a phishing cue). Target: **+40% average score improvement**.
- **Game progression**: tracking users moving from "Beginner" to "Advanced" tiers. Target: **60% of active users reach Advanced tier**.
- **Behavioral change**: reduction in forwarded/shared suspicious content before verification. Target: **75% of users report verifying information before sharing it**, up from baseline.

## Closing Statement

When older adults encounter suspicious information, they should never face uncertainty alone. And every verification should become an opportunity to learn. PRISMA is designed around the needs of older adults, but the media and information literacy skills it cultivates — critical thinking, source verification, responsible sharing, informed decision-making — are universal competencies. By starting with those most excluded, we build a solution that works for everyone.

PRISMA aims to make verification less necessary over time, by building lifelong media literacy, together.

---

## References

1. **KnowBe4 (2025).** *African Cybersecurity & Awareness Report 2025*. Survey of 800 users across 7 African countries. Findings: 35% lost money to online scams; 83% overconfident in detecting threats; 53% do not know what ransomware is; 37% have fallen for disinformation.
2. **The Sun Nigeria (2026).** "Deepfakes responsible for 7% of global fraud — Nigerian banks lose N52.26bn in 2024." *The Sun Nigeria*, February 2026.
3. **World Economic Forum (2025).** *Cybercrime Impact Atlas 2025*. Cybercrime costs in Africa rising from $192M to $484M, victims from 35,000 to 87,000.
4. **Interpol (2025).** *Global Financial Fraud Assessment 2025*. Deepfake-related fraud attempts up 340%; 1,400 Africans lost $2.8M to AI-powered romance scams; 8 million deepfakes expected globally by end of 2025.
5. **Smile ID (2025).** *Africa Identity Fraud Report 2025*. East Africa recorded the continent's highest biometric/document fraud rate (27% in 2024).
6. **TransUnion (2024).** *Africa Fraud Survey H2 2024*. South Africa: digital banking fraud up 45%, losses up 47% to near ZAR 3.3 billion.
7. **AARP (2024).** *Older Adults Express High Concern About AI Scams and Fraud*. 90% of older adults concerned about AI-based scams; 85% concerned about deepfakes used to defraud them.
8. **FBI IC3 (2025).** *Internet Crime Report 2025*. Deepfakes involved in $632M in investment-scam losses.
9. **Investigating the Internet Skills of Older Adults in South Africa (2024).** Only 3.6% of South African seniors use the internet.
10. **Actuarial Society of South Africa (2024).** Retirees identified as prime fraud targets due to pension capital access.
11. **Gallup–Stop Scams Alliance (2025).** 12% of successful scams in 2025 involved AI or deepfakes.
12. **UNESCO (2023).** *Global Media and Information Literacy Framework*. Core MIL competencies: critical evaluation, source verification, understanding algorithms and platforms, ethical participation, informed decision-making.
13. **Afrobarometer (2017).** *Dispatch No. 269: Sources of information in Benin*.

---

*Remaining items before submission: verify the co-design quotes and partner geography are consistent and real (see notes above), and spot-check the highest-impact statistics against primary sources.*
