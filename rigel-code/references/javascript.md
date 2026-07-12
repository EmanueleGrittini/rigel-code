# JavaScript / TypeScript / Node / React / Next.js / React Native

## Detection (JS.1)
`package.json` marks the stack; `tsconfig.json` adds TS; `next.config.*` marks Next.js; `metro.config.js` or `react-native`/`expo` deps mark React Native. Monorepo: operate from the NEAREST `package.json` above the touched files.

## Verify-command resolution (JS.2)
First hit per category wins. Never install packages to fill a gap — report it (G4).

| Gate | 1st choice | Fallback |
|---|---|---|
| typecheck | `npm run -s typecheck` if script exists | `npx --no-install tsc --noEmit` if `tsconfig.json` |
| lint | `npm run -s lint` if script exists | `npx --no-install eslint <changed files>` if config exists |
| test | `npm run -s test` if script exists | `node --test` if tests import `node:test` |

IF none exist THEN say so; do not invent a green gate.

## Pitfalls that mark junior/lazy output (JS.3)
- **JS.3.1** No floating promises: every promise awaited, returned, or explicitly voided.
- **JS.3.2** No `any`, no blind `as` casts: model the unknown (`unknown` + narrowing).
- **JS.3.3** Money in integer cents, never float arithmetic on currency.
- **JS.3.4** React: no derived state in `useState`; exhaustive effect deps (or a comment why not); `key` from data, never array index on reorderable lists.
- **JS.3.5** Never mutate props, state, or arguments; copy first.
- **JS.3.6** Tailwind: reuse configured tokens; no arbitrary values (`p-[13px]`) when a token exists.
- **JS.3.7** New tests follow the project's runner and file convention (check first, R1.3).

## Next.js specifics (JS.5)
- **JS.5.1** Respect the server/client boundary: `'use client'` only where interactivity requires it.
- **JS.5.2** Secrets never reach the client: nothing sensitive in client components or `NEXT_PUBLIC_*`.
- **JS.5.3** No hydration mismatches: nothing non-deterministic (`Date.now()`, `Math.random()`, locale formatting) in shared render paths.
- **JS.5.4** `next/link` and `next/image` over raw `a`/`img`.
- **JS.5.5** IF routing/config changed THEN `npm run -s build` joins the gate — unit tests can pass while the build fails.

## React Native specifics (JS.6)
- **JS.6.1** No web APIs (`document`, `window`, `localStorage`); use the platform modules the project imports.
- **JS.6.2** Long lists via `FlatList`/`SectionList`, never `map()` in a `ScrollView`.
- **JS.6.3** Respect existing platform-split files (`.ios.js`/`.android.js`); don't fork logic a second way.
- **JS.6.4** No browser here: gate = `tsc` + jest suite; state when device/simulator verification was not performed.

## Official documentation (JS.7)
Consult BEFORE writing any call not verified this session (R1.4); match the installed version.
- MDN: https://developer.mozilla.org · Node: https://nodejs.org/api
- TS: https://www.typescriptlang.org/docs · React: https://react.dev/reference
- Next.js: https://nextjs.org/docs · React Native: https://reactnative.dev/docs
- ESLint: https://eslint.org/docs
