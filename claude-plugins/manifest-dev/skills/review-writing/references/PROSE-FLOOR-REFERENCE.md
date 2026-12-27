# Prose Floor Reference

Rules holding across **every** prose deliverable, in either register (`docs` or `voice`).
Documentation-register rules live in `DOCS-STYLE-REFERENCE.md`; human-voiced craft rules live in
`WRITING-REFERENCE.md`. **Precedence.** A project's own style sheet or `AUTHOR_VOICE.md` outranks this reference;
`review-writing` applies that rule and is its one home. How you inspect the text — order and
passes — is yours.

---

## Substance and clarity floor

- **Specific over sterile.** Watch for stock wording (*seamless, robust, groundbreaking, delve,
  tapestry, landscape, leverage, unlock, foster*), compulsive signposting (*"It's worth noting
  that..."*, *"In conclusion, we have shown..."*), excessive hedging (*"may potentially offer what
  could be considered"*), abstract metaphor nouns (*substrate, wedge, flywheel*) standing in for a
  concrete mechanism, and repetitive rhetorical constructions (*"Not just X, but Y"*, tricolon
  synonym padding, stacked *"Moreover/Furthermore/Additionally"* openers) **when they replace
  concrete claims, hide meaning, or impair comprehension**. Report the concrete reader cost rather
  than flagging isolated words or useful parallel structure mechanically.
- **Direct, natural prose.** Prefer active voice by default (passive is fine when the object is the
  subject of interest or the actor is irrelevant), short familiar words over corporate padding,
  front-loaded paragraphs, whole sentences rather than over-compressed symbol-speak (*"parser
  rejects bad date → exit 2"*), straight quotation marks (`"` `'`), and purposeful boldface.
  Contractions are welcome in both registers.
- **No unsupported puffery or paste artifacts.** In neutral or technical prose, flag promotional
  superlatives (*world-class, stunning, breathtaking*) that substitute for evidence. Always fail
  sycophantic or assistant-voice fragments (*"Certainly!"*, *"Great question!"*, *"As an AI"*), and
  flag unrequested emoji.

## Accessibility floor

Binds any prose deliverable published as a document or page, in either register.

- Every informative image carries meaningful alt text; decorative images carry an empty alt
  attribute. Never put essential information, text, or code only in an image.
- Never rely on color, size, position, or directional language (*"the box on the right"*, *"see
  above"*) alone to carry meaning or locate content — pair visual cues with text labels and name
  the target (or use "preceding"/"following").
- Use real headings in logical order with no skipped levels or empty headings; give tables real
  header cells without merged cells and introduce each table clearly.
- Write link text that makes sense out of context (never bare *"click here"*), and warn the reader
  when a link triggers an unexpected action such as a download.
- Expand unfamiliar acronyms on first use, avoid double negatives, and avoid unnecessary all-caps
  or camel case in prose where screen readers spell them letter by letter.

## Inclusive-language floor

Binds every prose deliverable in either register.

- Replace dated exclusionary technical metaphors (*whitelist/blacklist*, *master/slave*, *sanity
  check*, *dummy*) with precise domain terms (*allowlist/denylist*, *primary/replica*,
  *controller/worker*, *coherence check*, *placeholder*). Where an existing code identifier forces
  the term, name it once as the literal identifier and use the preferred term thereafter.
- Use singular *"they"* as the general pronoun (never *"he/she"* or *"(s)he"*), person-first
  phrasing for disability (*"people with disabilities"*, never describing non-disabled people as
  *"normal"*), gender-neutral phrasing (*person-hours*, *humanity*, *staffed*), diverse non-parochial
  examples, and avoid figurative ableist terms (*crazy, insane, blind to, cripple, dumb*).
