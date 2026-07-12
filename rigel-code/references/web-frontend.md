# HTML / CSS / Tailwind / Bootstrap (no build pipeline)

Scope: static pages, landing pages, email templates, vanilla-JS widgets. IF a bundler or framework is present THEN use [javascript.md](javascript.md) instead.

## Verification without a toolchain (WEB.1)
No gate.sh path here; verification is behavioral and still mandatory (R3.4).
- **WEB.1.1** IF a browser/preview tool is available THEN open the page: zero console errors, layout intact at 375/768/1280px.
- **WEB.1.2** IF no browser THEN structural pass on the final file: tags balanced, unique `id`s, referenced assets exist on disk. State that visual verification was not possible.
- **WEB.1.3** Interactive JS: exercise every handler path (click, submit, error case), not only the happy one.
- **WEB.1.4** Scale verification to the change: text/attribute-only edits (copy, href, alt, meta) need only WEB.1.2 — no servers, no render pass. Reserve WEB.1.1 for changes that can move layout. Why: a full render on a two-attribute edit multiplies cost without adding evidence.

## Pitfalls that mark junior/lazy output (WEB.2)
- **WEB.2.1** Semantic HTML: `button` for actions, `a` for navigation, ordered headings, `label` bound to every input. Div-soup with click handlers is an automatic fail.
- **WEB.2.2** Accessibility floor: `alt` on images, visible focus states, contrast ≥ 4.5:1 on body text.
- **WEB.2.3** Layout with flex/grid; absolute positioning only for true overlays. IF you need z-index > 10 THEN the stacking approach is wrong.
- **WEB.2.4** One source of truth for design values: CSS custom properties (or Tailwind config). No hardcoded hex/px when a token exists (R2.4).
- **WEB.2.5** Breakpoints are content-driven; test by resizing, not by assuming.
- **WEB.2.6** Email templates: tables + inline styles ARE the correct pattern — never "modernize" them (R2.3).

## Bootstrap specifics (WEB.4)
- **WEB.4.1** Check the major version FIRST (R1.3): 4 vs 5 diverge (`ml-*` vs `ms-*`, `data-*` vs `data-bs-*`, jQuery). Writing v5 syntax into a v4 project fails silently.
- **WEB.4.2** Framework grid/utilities before custom CSS that duplicates them.
- **WEB.4.3** Customize via Sass variables or custom properties, never `!important` chains, never editing framework files.
- **WEB.4.4** JS components (modal, dropdown) need the bundle loaded: verify the script tag exists before wiring `data-bs-*`.

## Design-system fidelity (WEB.6)
When the task provides a design system (Figma, tokens, style guide), the deliverable mirrors it: fidelity outranks taste and habitual values.
- **WEB.6.1** Tokens are law, character-exact: IF the spec says 15px / 1.55 / #16161A THEN exactly that ships, never 16px / 1.5 / #161616.
- **WEB.6.2** IF a needed value has no token THEN resolve in this order: (1) reuse the closest compatible existing token; (2) only if none fits, ask (R0.1) or introduce ONE new value flagged explicitly. Never improvise silently: every deviation is visible to a design-trained eye. Same for ambiguous aesthetic decisions: ask with concrete options.
- **WEB.6.3** Deprecated/legacy token sets are off limits unless the spec says otherwise.
- **WEB.6.4** No unrequested external assets: a locally-licensed font means NO webfont/CDN import; keep the given fallback stack verbatim.
- **WEB.6.5** IF a Figma source is reachable (URL, MCP tools) THEN extract exact values from it instead of estimating from screenshots.
- **WEB.6.6** Verification: diff every spec property against the implemented value — the diff must be empty; report deliberate deviations explicitly.

## Official documentation (WEB.5)
Consult BEFORE using anything not verified this session (R1.4).
- HTML/CSS/Web APIs: https://developer.mozilla.org
- Accessibility (WCAG): https://www.w3.org/WAI
- Tailwind: https://tailwindcss.com/docs · Bootstrap: https://getbootstrap.com/docs
- Email client CSS support: https://www.caniemail.com
