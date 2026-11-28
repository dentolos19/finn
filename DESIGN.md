# Design System

Finn should feel like a calm, dark, mobile-first messaging app with large touch targets and short, friendly copy.

## Framework

- The UI uses React 18 with the Next.js App Router in [`src/app/src/app`](src/app/src/app).
- Components come from Material UI 5, and icons from `@mui/icons-material`.
- Emotion handles styling through `AppRouterCacheProvider` from `@mui/material-nextjs`.
- Animations use Framer Motion through [`AnimatedBox`](src/app/src/components/animated-box.tsx), a motion-wrapped MUI `Box`.
- Loading indicators use `BeatLoader` from `react-spinners`.

## Theme

- The theme in [`src/app/src/theme.ts`](src/app/src/theme.ts) uses the MUI dark palette and the Roboto font from `next/font/google`.
- `CssBaseline` resets global styles. [`globals.css`](src/app/src/app/globals.css) only defines the `pulsating` animation for the recording button.
- Style components with the MUI `sx` prop and theme values instead of new CSS files.

## Layout

- The root layout fills the viewport with a `main` box at `100dvh`.
- The chat page is a three-row grid: header toolbar, scrolling message list, and a bottom composer with reply chips and the voice panel.
- Bot messages float left and user messages float right inside `Paper` bubbles.
- The login page is a centered column that narrows on larger screens.

## Assets

- Topic card images live in `src/app/public/assets`.
- App icons and the web manifest live in `src/app/public`.
