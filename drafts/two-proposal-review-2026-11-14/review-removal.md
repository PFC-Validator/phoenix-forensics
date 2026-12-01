# Independent adversarial review: removal and controlled transition

Review date: 14 November 2026. This pass addresses the intended first proposal and the combined source draft at `../removal-proposal-2026-11-13/forum-copy/terra-governance-proposal.md`. A second pass on the new standalone text is recorded below when supplied. This is a documentary and implementation review, not a legal opinion or a finding of misconduct.

## Overall assessment

The strongest objection is that a community confidence vote does not supply missing incumbent signatures, a legally effective bylaw change, or control over separately administered contracts. Repeating “subject to applicable law” does not repair that implementation gap. The removal proposal must carry its own exact, narrowly scoped adoption instrument and a verified approval/implementation route; it must remain operable if the permanent-reform proposal fails.

The temporary 2-of-3 exception is defensible only as an expressly authorized, genuinely limited transition with independently enforceable restrictions. It remains a reduction in the number of people needed to act and must be described candidly. Removal should not be presented as a court-like misconduct determination or a substitute for the separate independent review.

## Findings register

### P1-01 — Critical: self-authorizing removal or dependence on the reform proposal

**Component attacked:** Removal, temporary multisig authority and any reliance on new Article 1.11.

**Objection:** Two supporters cannot use a future 2-of-3 permission to authorize the removal and configuration change that would create that permission. A confidence vote also cannot silently turn the present Signature Decision provisions into duties to sign. If Proposal 2 fails, references to “Binding Governance Decisions,” its deadlines, narrowed veto powers, its amendments or enforcement powers fail with it.

**Evidence:** Published bylaws §2.2.6 (`research/bylaws.txt:359`), §2.4.4.1 (`:467`), §3.1.3.2(c) (`:788`), §3.2.5.3 (`:1087`) and §7.3 (`:1446`). `research/board-config.json` records a 75% percentage threshold and `research/board-members.json` four members weighted 25 each. These are recorded snapshots, not verification of execution-day state. 0xPhilipp raised the legal-adoption distinction expressly in `research/topic-70.txt:64–76` and `research/topic-47.txt:288–290`.

**Fix:** Include the exact one-time transition instrument in Proposal 1. Define its own adoption date, commencement conditions, eligible approvals, reporting, expiry, independent review and publication authority. Before submission, publish the current Charter/bylaw/contract approvals, executable change sequence and fallback if signatures are absent. Removal and threshold change require the rules in force immediately before execution. Any missing or materially changed route returns to governance rather than being filled by unilateral discretion. Describe what is a community direction before adoption and what becomes a corporate duty after valid adoption.

### P1-02 — High: the same concentration objection remains available

**Component attacked:** Grounds relying on A272 while requesting 2-of-3.

**Objection:** “You opposed their two-person control and now request two-person control for the remaining directors.” A community vote distinguishes the authorization source, but does not erase the concentration risk. “Ordinary Foundation business within approved mandates and budgets” is wide enough to permit investments, large movements and payments during a long transition.

**Evidence:** Existing combined draft acknowledges A272's failed two-of-three proposal. 0xPhilipp's documented response in `research/thread47-extra-20.json`, post 57, offered a legally binding off-chain restriction except for onboarding and argued replacement need not be simultaneous. A291 proposed separate community approval before reducing to three, and failed. These mitigations must not be omitted when discussing his position.

**Fix:** Acknowledge the tradeoff expressly. Prefer completing the fifth-seat appointment before or together with removal where feasible, without letting an unscheduled appointment make removal indefinite. Restrict any actual 2-of-3 period to a published continuity/election/security schedule with recipients, amounts or caps, duration and authorization references. Prohibit new related-party funding, director-compensation increases, discretionary long-term commitments, incumbent-selected replacements, constitutional changes beyond the passed transition, and discretionary asset transfers or investments outside the published authorization. “Already budgeted” must not turn a previously discretionary future award into an enforceable obligation. Explain that criticism of A272 concerns the combination and authorization of personnel and authority changes, not that a two-of-three threshold itself proves wrongdoing.

### P1-03 — High: seat order and time triggers can produce inconsistent authority

**Component attacked:** 2-of-3, then 3-of-4, then 3-of-5; preservation of #4855.

**Objection:** The fifth-seat election may finish before removal, after removal, or after a further vacancy. A textual sequence that assumes removal always leaves three could accidentally reduce four serving directors' threshold or create a sixth seat. Two sequential elections and normal nomination, questions, vote and onboarding periods can exceed 60 days without misconduct.

**Evidence:** `research/native-4855-summary.txt` requires separately identified sequential elections and preserves three affirmative approvals for intermediate configurations. Its fifth-seat nominations opened on passage, with 14 days for nominations and at least seven days for questions. Its rules allow review periods, runoffs and reopened nominations.

**Fix:** Enumerate the cases. Five before removal means four after removal and at least three approvals, with no 2-of-3 activation. Four before removal means three after removal; the existing fifth-seat process is preserved and its appointee restores four serving directors, after which the replacement-seat election restores five. Do not restart completed valid stages or reuse one elected candidate to fill two seats. Never authorize fewer than three serving directors. The exceptional clock begins at lawful activation, ends earlier when a fourth director takes office, and never resets or revives after a later vacancy. Preserve #4855's specific appointment timetable rather than replacing it with a general 21-day period by implication.

### P1-04 — High: a 60-day written expiry does not disable technical power

**Component attacked:** Expiry and continuity carveouts.

**Objection:** If the same contracts and keys still execute unrestricted two-person transactions on day 61, “discretionary authority lapses” is only a legal/policy restriction. A broad “essential services” or “security” exception can become a permanent discretionary mandate. Requiring a third approval after expiry could instead prevent the promised continuity and election work.

**Evidence:** Existing proposal text itself recognizes that bylaws alone do not remove technical control. The contract snapshot is a general voting threshold, not a category- or time-limited authorization engine. #4855 specifically calls for testing abstentions and old proposal snapshots.

**Fix:** Publish an implementation-specific enforcement matrix: what the contract blocks, what remains technically possible but prohibited, and who independently checks and can stop violations. Test start, fourth appointment, expiry, formal abstentions, recusals, pending proposals and any queued old-snapshot transactions. Specify a narrow post-expiry allowlist for election execution, essential security and demonstrably enforceable obligations, with documented disinterested approval and capped terms. No general default renewal; fresh community approval and valid adoption are necessary for continued discretionary authority. Do not claim a technical safeguard exists before it is implemented and tested.

**Legal-source cross-check:** [Foundation Companies Act (2025 Revision), §12(4)](https://legislation.gov.ky/cms/images/LEGISLATION/PRINCIPAL/2017/2017-0029/2017-0029_2025%20Revision.pdf) protects good-faith counterparties from having to investigate bylaw compliance. Internal restrictions should not be described as automatically invalidating every prohibited external commitment. Counsel must assess effective transaction controls and counterparty terms.

### P1-05 — High: “ERIS-owned” terminology can retrospectively waive the handover

**Component attacked:** “Administration may remain with, or return to, ERIS.”

**Objection:** That sentence purports to permit the very retained control criticized in the grounds. Treasury investment not establishing intellectual-property ownership is a different issue from a published undertaking to transfer specified contract powers.

**Evidence:** `research/tla-launch.md:144–169` distinguishes contract migration administration, internal ownership/configuration and multiple controller roles; it expressly provides for admin transfer after one month and owner transfer after three. `research/thread47-extra-20.json`, post 55, records 0xPhilipp's stated rationale: ERIS continued developing and operating the contracts and considered transfer to the current Board inappropriate. This is a documented position, not proof of motive. A partial migration-admin transfer is not evidence that all other scheduled roles were transferred.

**Fix:** Delete blanket permission to retain or return authority. Preserve the original commitments and associated rights without asserting that every ERIS contract or IP asset belongs to the Foundation. Require a contract-and-permission schedule identifying commitment provenance, current holders, intended successors, pending ownership offers, all upstream override/migration paths, exact transactions and independent evidence. Credit completed transfers. Make any variation a separately specified approval under the relevant legal/governance procedures. Distinguish removal from office, removal from the multisig and completion of authority handover; a disputed handover must not preserve the removed seat indefinitely.

### P1-06 — High: conflict compliance and payment authorization are distinct

**Component attacked:** Interim eligibility, disclosures, milestone approval and beneficiary recusal.

**Objection:** An approval to keep serving despite a conflict does not approve a particular payment. Conversely, missing public evidence does not establish no historical disclosure ever happened. If every remaining director has a relevant conflict, a promise of two or three independent approvals is impossible. A beneficiary can approve an upstream budget or acceptance certificate even if excluded only from the final payment vote.

**Evidence:** `research/bylaws.txt:1222–1239` requires continuous monitoring and, for an aware ongoing material conflict, resignation unless full relevant circumstances are disclosed to both Board and community and continued participation approved by a majority of disinterested directors. In `research/thread47-extra-60.json`, post 91, 0xPhilipp says milestone verification is done by other directors and payment release is a formality. That account must be tested against records, not dismissed solely because the beneficiary signed.

**Fix:** Require all directors exercising transition powers to provide current declarations, dated historical disclosures, continued-participation approvals and conditions, with a secure route for protected supporting material and useful public summaries. Identify incomplete records as such and allow an answer. Separate existing-rule compliance from new prospective transaction controls. Require disinterested commercial justification, budget approval, milestone acceptance and release; keep the numerical minima unchanged despite recusals. Related businesses include controlled entities and direct/indirect material economic interests, but ordinary ecosystem exposure is not automatically disqualifying. If insufficient disinterested directors remain, halt the affected discretionary act and use a specifically authorized lawful route; do not manufacture substitute signatures. Existing obligations and safety work require bounded, independently approved arrangements.

### P1-07 — High: enforcement can be blocked by the same disputed signers

**Component attacked:** Independent obstruction review and referral to Cayman counsel.

**Objection:** Who appoints and pays the reviewer and counsel if those transactions require signatures from the people being assessed? A reviewer cannot determine a binding legal dispute or compel a private-key holder merely because the proposal names them. A standing Supervisor must not be assigned invented unilateral removal or signature-substitution powers.

**Evidence:** `research/bylaws.txt:524–533` and `:634–645` contain a tension between emergency-removal facilitation and the express restriction on an Emergency Supervisor's removal/directing powers. Section 7.2 (`:1382`) contains dispute-notice and confidential arbitration provisions. Section 6.5 (`:1367`) preserves accrued indemnity rights after departure. The supplied MB response relies specifically on the separate legal entity, standing Supervisor and legal advice.

**Fix:** Complete a pre-submission route dossier identifying the instructing principal, standing, authorized appointment/funding, budget cap, independence, records access, required notices, arbitration/court options and authority if incumbent signatures are withheld. Obtain qualified Cayman advice on the actual documents, including Charter and participation agreements. Do not promise the standing Supervisor or a general confidence vote can bypass them. Review claimed obstructions within seven days as an initial independent assessment, while legal determination follows the competent procedure. Publish authorized summaries and timelines; privilege and statutory protections survive. Preserve valid accrued contractual and indemnity rights; require separate lawful approval for replacement technical services. Unfunded enforcement language is an unresolved prerequisite, not a completed safeguard.

**Legal-source cross-check:** The official Act's §19 court route has specific directorship/supervisory difficulty conditions and authorized applicants; refusal of a vote is not itself proof those conditions are met. Section 16(4) also addresses a secretary's Part 5 application authority, subject to the constitution. The route dossier should assess the secretary's position as well as the Supervisor's. [Foundation Companies Act, §§16 and 19](https://legislation.gov.ky/cms/images/LEGISLATION/PRINCIPAL/2017/2017-0029/2017-0029_2025%20Revision.pdf)

### P1-08 — Medium: predetermining misconduct invites a fair due-process objection

**Component attacked:** Removal grounds and sequencing before independent review.

**Objection:** An independent review in Proposal 2 cannot vindicate allegations in advance, and may not pass. Failed A296 and aligned votes do not prove a dishonest plan; opposing amendments before they are validly adopted is not automatically unlawful obstruction. Removal rhetoric must not treat a confidence decision as a fraud or liability judgment.

**Evidence:** Published §2.2.6 contemplates removal with or without cause subject to restrictions. A296's recorded ballots show nonparticipation, not a stated reason. Topic 70 post 4 expressly calls for legal review, eligibility checks and investigation. The ERIS explanation and independently verified-milestone assertion are relevant responses that should remain visible.

**Fix:** State that voters decide whether they retain confidence and request removal through the lawful route. Preserve a clear right of written response and link it; identify facts, interpretations and unresolved matters separately. Explain why a confidence decision is being requested now without asserting that every allegation is proved or that the independent review has a predetermined outcome. Review all directors and projects under common standards. Retain that A272 failed; that other directors approved Estima's original grant; that the Superbolt example had three YES votes; that gross funding is not personal profit; and that timing or voting agreement alone does not establish motive.

## Documented objections to address directly

These are grounded in published statements; they are not predictions of intent or private behavior.

| Documented position | Strong response the text must earn |
|---|---|
| “Governance does not unilaterally amend bylaws or legally appoint directors” — topic 70 post 4 | Exact adoption instrument, current-document route and no self-authorization. |
| “Eligibility, legal review and formal procedures remain necessary” — topic 70 post 4 | Preserve objective checks and existing #4855 stages; distinguish an identified obstacle from an indefinite policy veto after valid adoption. |
| “An election cannot replace independent investigation” — topic 70 post 4 | Removal is a confidence decision; factual investigation is independent and may reach any supported conclusion. |
| “ERIS retains administration because it operates the contracts and distrusts the present Board” — topic 47 post 55 | Inventory the exact transfer commitments and authority, preserve existing rights and provide a secure qualified successor; do not infer ownership from Treasury exposure. |
| “Removing and replacing should be separate; I would restrict my votes except onboarding” — topic 47 post 57 | Explain the bounded transition, measurable expiry, technical limitations and independent controls; acknowledge his proposed restriction was offered but not adopted. |
| “Other directors verify milestones; release is a formality” — topic 47 post 91 | Request dated acceptance and approval records, then apply prospective independent controls uniformly. |
| “The Foundation is engaging its standing Supervisor and legal advisers” — user-supplied MB response | Coordinate with that engagement when independent and adequately scoped; require role, authority, deliverables and timetable, without claiming legal advice itself is obstruction. |

## Acceptance checks for the revised first proposal

- It can be understood and lawfully implemented without Proposal 2 passing or its definitions existing.
- No new rule purports to authorize its own adoption.
- The exact text, immutable references and current authority route exist before submission; unresolved technical/legal evidence is clearly marked pending.
- Removal from five to four never starts two-person authority.
- The fourth serving director ends the exception, and later vacancy cannot revive it.
- A second vacancy does not authorize two-member governance.
- Expiry is tested against pending proposals and actual code, with legal-only restrictions labeled honestly.
- The existing fifth-seat process is not restarted, merged or repurposed to fill two seats.
- No beneficiary approves its own budget, milestone acceptance or payment release; recusals do not lower the minimum.
- Enforcement appointment, access and funding do not depend solely on an untested promise of cooperation by the subject of review.
- Original handover commitments are preserved, completed transfers credited, and no blanket ERIS exception remains.
- Office removal is not delayed by incomplete asset handover; handover is not declared complete merely because a multisig key was removed.

## Revised standalone draft recheck

Reviewed `proposal-1-removal.md`, SHA-256 `2b6f7e9be0fd14dee0f54d177c6bea4ccf60d5af50bd845ac2093a517d03b12e`. Findings below refer to that version, before any subsequent root corrections.

**Verdict:** The new first proposal resolves the principal structural drafting defects. It expressly excludes dependence on Proposal 2, prohibits self-authorization, preserves the fifth-seat process, handles removal before/after the fifth appointment, separates office/key/handover milestones, removes the blanket ERIS exception, preserves original commitments and accrued rights, distinguishes actual code enforcement from bylaw duties, and makes the missing dossier/schedules/funding submission-blocking. Its post-day-60 caretaker permission is expressly confined to the incorporated continuity schedule and excludes discretionary investment and new grants. These are material improvements, not verification that the future execution route is available.

### Remaining actionable drafting defects

1. **P1-R1 — High: an unmade referral can stop the enforcement clock.** Section 5 requires assessment within seven days “of its referral,” but does not identify who must refer or when. A missed-deadline notice could be published indefinitely without starting the assessor's clock. **Fix:** Make the missed-deadline notice (or the time it was required) automatically trigger referral to the accepted assessor. Require the named coordinator to send the available record by the next calendar day. Start the seven-day preliminary-assessment period from that fixed trigger; missing records are reported and pursued rather than restarting the clock. Preserve necessary time for a competent final legal opinion.

2. **P1-R2 — Medium: distinguish the transition's duration from the two-approval interval.** Section 4 says “From valid adoption,” supplies rules for four/five directors and has no sunset; Appendix A's special two-approval interval ends at the fourth appointment. It is unclear whether the wider payment/record requirements then lapse, continue until all handover/elections finish, or become permanent even if Proposal 2 fails. **Fix:** Define a Transition Period separately from the 2-of-3 Period and state which controls survive which endpoint. A defensible temporary rule continues the Section 4 safeguards and reports until the removal, scheduled handover and approved replacement appointments are complete; overdue acts and enforcement duties survive the expiration of discretionary authority. If permanent baseline controls are intended, disclose that scope expressly instead of calling the entire package temporary.

3. **P1-R3 — Medium: the conflict reviewer needs an independent P1 appointment.** Section 1 expressly requires an accepted technical verifier and independent Cayman advice; Section 4 sends protected historical conflict evidence to an “authorized independent reviewer” without specifying that reviewer's appointment, competence, records authority or funding. **Fix:** P1's incorporated dossier must name an accepted reviewer with a competent conflict/commercial remit or expressly assign that remit to an appropriately qualified existing appointee. Cover the §4.6.2 records, disinterested approvals, conditions and disputed acceptance evidence with response rights. Do not depend on Proposal 2's larger review commission.

4. **P1-R4 — Medium: preserve the relevant proposed safeguard and primary citations in the standalone grounds.** Section 83 acknowledges A291 but omits 0xPhilipp's offered off-chain voting restriction except onboarding. Several material factual grounds have no direct primary citation in the new standalone file. **Fix:** Add the offered-but-unadopted restriction with [topic 47 post 57](https://forum.phoenix.money/t/phoenix-foundation-appointment-of-an-emergency-supervisor/47/57). Link the relevant A272/A291/A296 proposals and ballots, ERIS proposal 9 transaction, A266/A271/A299 and [milestone-verification response](https://forum.phoenix.money/t/phoenix-foundation-appointment-of-an-emergency-supervisor/47/91). Retain the public full case, disputed facts and response opportunity before voting. No need to add claims about motive or general inability to act.

5. **P1-R5 — Medium: define valid adoption operationally.** Several seven-/thirty-day duties start from “valid adoption,” while community passage, corporate adoption, removal and technical activation are distinct events. **Fix:** Define valid adoption as documented completion of the exact approvals and instruments named in the incorporated dossier; identify who verifies and records the completion time. Publication delay must not restart it. State how the Section 1–5 implementation/conflict/reporting duties become binding on the responsible persons through that adoption instrument, since the quoted Appendix currently contains only §3.2.1.8. Set a named post-passage coordinator and a first status date even if adoption is outstanding, without representing an unadopted new duty as already enforceable. The new Article 1.11 in Proposal 2 must not be used to fill this gap.

### Matters now correctly disclosed as unresolved evidence or authorization

- **Lawful route:** The actual current Charter, participation agreements, valid amendment/removal approvals, competent signer set, refusal alternatives and relevant arbitration/court route are still required. A written confidence vote or proposed bylaw cannot manufacture them.
- **Controls and authority:** The complete current contract/permission schedule, exact transactions, successor acceptance, tested threshold/snapshot transitions and treatment of residual unrestricted execution paths remain to be independently verified.
- **Continuity and budget:** The dossier must replace “essential,” “long-term,” “existing budget” and “necessary security” with concrete allowed acts, limits, counterparties, amounts/caps, durations and funding authority. Legal/verification funding must be available through the identified route; further-litigation approvals must be identified without pretending they are already granted.
- **Historic compliance:** Dated conflict disclosures, continued-participation approvals, acceptance evidence and explanations of any outstanding handover are still evidence requests. The proposal correctly does not treat their current absence from this file as adjudicated misconduct.
- **Execution-day facts:** Refresh membership, operative configuration, #4855 stages, A296 successors and explanations before submission. The current timestamped A296 account is properly qualified but is not a substitute for that refresh.

### Fair counterarguments that remain choices, rather than wording defects

- A voter can prefer completing the fifth-seat election before deciding removal. The draft acknowledges that choice and preserves the election; no factual edit can eliminate it.
- A voter can reject any reduction to two required affirmative approvals. Community authorization, limits and review mitigate that concentration but do not erase it. The draft now describes that tradeoff honestly.
- A voter can want an independent investigation before a confidence decision. The draft distinguishes removal without a misconduct finding and preserves responses; it should not claim that distinction obliges voters to support removal.
- A record of substantive contributions and a genuine safety concern can coexist with unresolved handover or conflict-compliance questions. The draft appropriately avoids treating service delivery as either exoneration or proof of wrongdoing.
