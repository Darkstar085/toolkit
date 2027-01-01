---
name: design
description: >-
  Personal UI and visual design rules for apps, websites, components, dialogs,
  sheets, and layouts. Covers core visual craft, OKLCH color palettes, web hero
  layouts, interaction principles, and Jetpack Compose patterns (Vitro Liquid
  Glass, concentric pills, bouncy bottom sheets, lens-lift sliders, accent
  picker, About page, and Settings icon consistency). Use on every UI build,
  edit, redesign, or review across web and native mobile.
license: MIT
metadata:
  author: Sipun Ku Mahanta (Darkstar085)
  copyright: Copyright (c) 2027 Sipun Ku Mahanta <sipunkumar85@gmail.com>
  version: "2.0.0"
---

<!-- Copyright (c) 2027 Sipun Ku Mahanta <sipunkumar85@gmail.com> -->

# Design System & Craft Rules

Personal default rules for every UI you build, edit, or review across web and native mobile. Pair with `m3-expressive` when specifying Material 3 Expressive tokens in Compose, and run `anti-slop` when auditing or polishing screens.

## Quick Routing

| Need | Jump to |
|---|---|
| New screen, component, or redesign | [1. Mockup Variations First](#1-mockup-variations-first) |
| Radii, borders, icons, depth, masks | [2. Core Visual Craft](#2-core-visual-craft) |
| Web palettes, gradients, `color-mix()` | [3. Color & Palette](#3-color--palette) |
| Web viewport heights, heroes, effects | [4. Web Layouts & Selective Effects](#4-web-layouts--selective-effects) |
| UX laws, transitions, buttons, toggles | [5. Interaction & Motion Principles](#5-interaction--motion-principles) |
| Pills, CTAs, sheets, sliders, color picker | [6. Compose Components](#6-compose-components) |
| Vitro blur/refraction theme & overlays | [7. Vitro Liquid Glass Theme (Compose)](#7-vitro-liquid-glass-theme-compose) |
| About page & Settings icon rules | [8. Screen Templates & Consistency (Compose)](#8-screen-templates--consistency-compose) |

---

## 1. Mockup Variations First

When designing anything new or redesigning a screen, component, or site, do not jump straight into writing the final implementation on your own pick:

1. Present **2 to 4 genuinely different mockup variations** (distinct layout, hierarchy, tone, or interaction direction).
   - Web UI: prefer an interactive live switcher (or preview mockups).
   - Mobile/native UI: present clear wireframes, visual mockups, or concise side-by-side options.
2. Briefly explain what each variation optimizes for and ask which one to proceed with (or what to mix).
3. Build the full implementation only after the user picks a direction.

Skip this step only for direct bug fixes, minor tweaks, or when the user already specified the exact design.

---

## 2. Core Visual Craft

1. **Concentric (nested) corners**:
   - Count every pixel between edges: `inner = outer - (padding + border)`.
   - CSS: `border-radius: calc(outer - padding - border)`. Compose: `outerRadius - inset - borderWidth`.
   - Roomy-padding exception: floor the inner radius at `outer / 2` for medium gaps. Once the child visually separates from the outer frame, use the child's own radius.
2. **Alpha borders**: Use translucent borders instead of solid hex values (`rgb(0 0 0 / 0.12)` light, `rgb(255 255 255 / 0.12)` dark, or `onSurface.copy(alpha = 0.12f)` in Compose) so borders blend cleanly over any surface.
3. **Matched icon weight**: Match icon `stroke-width` to the visual weight of adjacent text.
4. **Masked carousel edges**: Fade scrolling carousel and rail edges (`mask: linear-gradient(90deg, transparent, black 15% 85%, transparent)`) instead of hard clipping.
5. **Blurred icon swaps**: Apply `filter: blur(4px)` to outgoing icons during state swaps (such as copy to check) so transitions feel smooth.
6. **Dark mode depth**: Show elevation with progressively lighter surface tones (higher = lighter), since drop shadows barely read on dark backgrounds.
7. **Multiply blending for white-background photos**: Use `mix-blend-mode: multiply` on product shots over light or tinted surfaces so white backgrounds blend away.

---

## 3. Color & Palette

1. **OKLCH palettes**: Build web color palettes in OKLCH instead of HSL for perceptually uniform lightness across hues.
2. **OKLCH gradients**: Interpolate in OKLCH (`linear-gradient(90deg in oklch, blue, orange)`) so midpoints stay vivid instead of graying out.
3. **CSS `color-mix()` for tints and states**: Derive hover states, tinted borders, and shades from one brand token with `color-mix(in oklch, var(--brand) 80%, black)` (mixing `in oklch` avoids muddy sRGB midpoints).
4. **Clean gradient borders (`background-clip: border-area`)**: Prefer `background-clip: border-area` over double-background hacks for transparent-center gradient borders. Register `@property --angle { syntax: "<angle>"; initial-value: 0deg; inherits: false; }` to animate a rotating `conic-gradient`.

### Golden Ratio Palette (HSB/HSV)

When deriving a 4-color palette from one brand color `(H, S, B)`:

1. **Main**: Brand color `(H, S, B)` (example: `77°, 67%, 97%`).
2. **Accent**: Subtract `137.5°` from hue (wrap mod `360°`), keep `S`, set `B = 95%` (example: `299.5°, 67%, 95%`).
3. **Light shade**: Keep `H`, multiply `S × 0.382`, set `B = 81%` (example: `77°, 26%, 81%`).
4. **Dark shade**: Keep `H` and `S`, multiply `B × 0.382` (example: `77°, 67%, 37%`).

On the web, verify foreground/background contrast and express the final ramp in OKLCH.

---

## 4. Web Layouts & Selective Effects

- **Dynamic viewport height**: Use `100dvh` for full-height app shells and tall sections so mobile toolbars do not clip content. Use `100svh` for static marketing heroes that should not shift on scroll.

### Hero Layout Alternatives

Avoid defaulting to a centered heading + subtitle + button stack:

- **3-column editorial split**: Left (`Title`, `Media`, `Text`), center (tall dominant `Image`), right (`Card`, `Text`, `CTA`).
- **Product showcase split**: Left (`Media` / slider), center (tall `Product image`), right (`Badge`, `Title`, `Price`, `CTA`).
- **Bento cutout grid**: Top-left (`Title`, thumbnail, `Text`, dual buttons), top-right (large `Image`), bottom (wide `Image` + corner `Product` card).
- **Display type over background shape**: Centered bold `Title`, short `Text`, and dual `CTA`s over a large geometric arc or ring graphic.

### Niche Website Effects (Selective Hero Moments)

Pick at most one per hero or landing page when it fits the product (skip on utility apps, and always provide a static reduced-motion fallback):

- Exploded view (scroll separates labeled layers)
- Before / after hero (draggable divider)
- Liquid distortion (ripples/morphs between states)
- Particle portrait (3D points reacting subtly to cursor)
- Dither explosion (dot-matrix disperses on scroll)
- Magnetic type (letters push away and spring back)
- Spotlight reveal (cursor acts as flashlight)
- Gravity headline (letters drop and respond to flicks)
- Infinite zoom (scroll zooms into the next section)
- Split-flap headline (characters flip like a departure board)

---

## 5. Interaction & Motion Principles

### UX Principles

- **Pulse to confirm**: Give success confirmations (Saved button, toggle) a brief, subtle pulse.
- **Expand the same element**: Morph from the source element (shared layout) instead of swapping in a disconnected view.
- **Rubber-band edges**: Resist slightly past scroll boundaries and spring back instead of hard-stopping.
- **Reveal with masks**: Use clip or gradient masks for reveals instead of plain opacity fades.
- **Stage the focus**: Dim or push back the background so modals, rename dialogs, and active sheets hold focus.
- **Frequency of use**: The more often an action runs, the less it should animate.
- **Fitts's law**: Keep primary targets generously sized and close to cursor or thumb.
- **Hick's law**: Reduce competing choices so decisions stay fast.
- **Doherty threshold**: Respond within 400ms; use optimistic updates for lightweight actions.

### High-Craft Transitions

Use purposefully (never on high-frequency keyboard actions, always respect reduced motion):

1. **Dark-mode wipe**: Reveal the new theme outward from the toggle (radial `clip-path` or ink mask).
2. **Number odometer**: Roll changing digits vertically instead of swapping text instantly.
3. **Text decode**: Briefly scramble before resolving into the headline (rare hero moments only).
4. **Drag lift**: Raise dragged card, grow shadow, part neighboring rows for the drop slot.
5. **Avatar fan-out**: Spread overlapping avatar stacks on hover or focus.
6. **Toast stack**: Compress stacked notifications and expand on hover or tap.
7. **Swipe actions**: Slide row sideways while trailing actions stretch in behind it.
8. **Checkmark draw**: Stroke the circle closed, then draw the checkmark path.
9. **Carousel depth**: Scale down and slightly blur side cards while the active card stays sharp.
10. **Delete collapse**: Fold the removed row away vertically and close the gap below.

### Button & Toggle Interactions

Pick restrained interactions matching the surface (skip decorative hover effects on touch-only UIs):

- **Buttons**: Hover (`Magnetic`, `Liquid Fill`, `3D Press`), Motion (`Morphing`, `Elastic`, `Border Chase`), Reveal (`Text Roll`, `Ripple`, `Split Reveal`), Feedback (`Spotlight`, `Progress Morph`, `Success Transition`).
- **Toggles** (one consistent pattern per surface): Motion (`Elastic Switch`, `Liquid Morph`), State (`Day / Night`, `3D Rocker`), Preferences (`View Switch`, `Lock / Unlock`), Controls (`Sound Toggle`, `Power Dial`).

---

## 6. Compose Components

### Concentric Glass Pill (Navigation, Chips, CTAs)

1. **Outer container**: `RoundedCornerShape(outerRadius)` (`28.dp` for `56.dp` CTA pills, `24.dp` to `32.dp` for floating nav bars, `20.dp` for chips). Keep fill `Color.Transparent` when glass is enabled (`drawBorder = glassEnabled`). Non-glass fallback: `surfaceContainerHigh.copy(alpha = 0.96f)` with `0.85.dp` hairline (`onSurface.copy(alpha = 0.12f)`). Avoid heavy opaque horizontal gradients.
2. **Concentric inner pill**: `4.dp` inset, `innerRadius = (outerRadius - inset - borderWidth).coerceAtLeast(outerRadius / 2f)`. Fill with `primary.copy(alpha = 0.16f)` (up to `0.22f` for final-step primary CTAs), `Color.Transparent` when unselected.
3. **Content**: Active content uses `primary` (`onSurface` / `onSurfaceVariant` when unselected). Keep labels short and plain.

### Concentric Pill Buttons (CTAs & Dialog/Sheet Actions)

Use for full-width CTAs, dialog actions, sheet dismiss pills, and primary actions (not tiny icon buttons or inline text links):

1. **Outer shell**: `height = 48.dp` (`52.dp` for prominent bottom CTAs), `CircleShape`, `0.85.dp` border:
   - **Tonal** (default: *Check for updates*, *Close*, *OK*, *Clear*): fill `primary.copy(alpha = 0.08f)`, border `primary.copy(alpha = 0.24f)`.
   - **Primary** (commit: *Download*, *Fetch*, *Disable*, *Try again*): fill `primary.copy(alpha = 0.16f)`, border `primary.copy(alpha = 0.34f)`.
   - **Neutral** (secondary dismiss: *Cancel*, *Later*): fill `onSurface.copy(alpha = 0.05f)`, border `onSurface.copy(alpha = 0.14f)`.
2. **Concentric inner pill**: `4.dp` inset, `innerRadius = (outerRadius - 4.dp - 0.85.dp).coerceAtLeast(outerRadius / 2f)` (`19.dp` at `48.dp` height). Fill: `primary.copy(alpha = 0.16f)` (tonal), solid `primary` (primary), or `onSurface.copy(alpha = 0.06f)` (neutral).
3. **Content & disabled state**: `primary` (tonal), `onPrimary` (primary), `onSurface` (neutral). `18.dp` icon, `8.dp` gap, `labelLarge` / `SemiBold`, `horizontal = 14.dp` padding, `alpha = 0.45f` when disabled.

### Apple Liquid Glass Buttons & Overlays

1. **Clean interior**: Keep the button container `Color.Transparent` inside real backdrop blur. When placing white controls over bright imagery, use one soft outer gradient scrim behind the bar instead of darkening each button.
2. **Top-lit specular rim (`0.85.dp`)**:
   - Dark: `Brush.linearGradient(listOf(White 0.42f, White 0.14f, White 0.06f), Offset.Zero, Offset(420f, 420f))`
   - Light: `Brush.linearGradient(listOf(White 0.98f, White 0.45f, Black 0.08f), Offset.Zero, Offset(420f, 420f))`
3. **Inside captured backdrop (no recursive blur)**: Skip backdrop blur and layer `Black.copy(alpha = 0.20f)` + vertical gloss (`White 0.22f -> 0.04f`) + `0.85.dp` top-lit border.
4. **Press & fallback**: Pair with a subtle spring press scale, extract one shared composable for repeated overlays, and fall back to solid/scrim containers with alpha hairline borders when glass is off.
5. **Sheet & dialog CTAs**: Full-width rounded pill (`48–50.dp`, `CircleShape`), solid `primary` for commit and tonal `primary.copy(alpha = 0.14f)` with `primary` text for secondary dismissal.

### Bouncy Bottom Sheet & Drag-to-Close

1. **Entrance**: Anchor at bottom center (`TransformOrigin(0.5f, 1f)`). Animate `offsetY` `420.dp -> 0f` (`spring(0.62f, Spring.StiffnessMediumLow)`) and `scale` `0.92f -> 1f` (`spring(0.58f, Spring.StiffnessMediumLow)`).
2. **1:1 drag & rubber-band**: Track downward drag 1:1 with `detectVerticalDragGestures`, fading backdrop alpha (`0.45f * (1f - dragFraction)`). Upward past `0f`, damp movement (`dragAmount * (0.28f / (1f + abs(offsetY) / 90f))`) with vertical stretch (`scaleY = 1f + stretchFactor`, `scaleX = 1f - stretchFactor * 0.55f`, capped ~`4%`). Dismiss past `120.dp`; otherwise spring back (`0.58f`).
3. **Dismiss & wide screens**: Route `BackHandler` and backdrop taps through one `animateDismiss()` helper (`220ms` out before `onDismiss()`). Remove floating underlying bars immediately when a glass sheet opens. Cap sheet width at `560.dp` and dialog width at `460.dp`.

### Accent Color Picker

1. **Header with live hex pill**: Title + short subtitle on the left; trailing `CircleShape` pill with active color dot (`10.dp`, `0.5.dp` `White 0.45f` hairline) and uppercase `#RRGGBB` label on `color.copy(alpha = 0.14f)` with `0.85.dp` `color.copy(alpha = 0.30f)` border.
2. **8-swatch single row (app default first)**: Put the app's own default brand color first (use Blue `#2196F3` only for new apps with no default). Fit all 8 swatches on one row with `Arrangement.SpaceBetween` and no horizontal scroll.
   - Reference hues: Indigo (`0xFF5E5CE6`), Violet (`0xFFAF52DE`), Rose (`0xFFFF375F`), Red (`0xFFE92B2B`), Amber (`0xFFFF9F0A`), Emerald (`0xFF30D158`), Teal (`0xFF40C8E0`).
   - `36.dp` `CircleShape` targets: selected has `2.dp` own-color border, `preset.copy(alpha = 0.14f)` fill, `3.dp` gap, inner swatch with `0.85.dp` `White 0.35f` border, and centered `15.dp` white checkmark. Unselected has `3.dp` outer padding and `0.85.dp` `onSurface.copy(alpha = 0.14f)` border.
   - Keep **Solid / Gradient** toggle as a Concentric Glass Pill (`RoundedCornerShape(20.dp)`, `4.dp` inset, `primary.copy(alpha = 0.16f)` active tint).
3. **Hue slider**: `14.dp` `CircleShape` track filled with HSV gradient (`0..360 step 30`, `S = 0.78f`, `V = 0.92f`) and `0.75.dp` `onSurface.copy(alpha = 0.14f)` border. `26.dp` circular glass thumb (white fallback when off), `2.5.dp` white outer ring, `4.dp` padding, inner active-color circle.

### Lens Lift Tactile Sliders

1. **Pill thumb (`28.dp x 18.dp`, `CircleShape`)**: Shared `MutableInteractionSource` observing pressed + dragged states. While active, animate `scaleX` `1f -> 1.48f`, `scaleY` `1f -> 1.42f`, `elevation` `3.dp -> 10.dp` with `spring(0.62f, 420f)` (`0.68f / 400f` for elevation). Crossfade fill from `White` to frosted glass (`White 0.24f` dark / `0.44f` light, `160ms`) with `1.2.dp` specular rim (`White 0.92f -> 0.34f`).
2. **Track**: `6.dp` `CircleShape`, `onSurface.copy(alpha = 0.16f)` inactive, `primary` active.
3. **Hue & scrubber thumbs**: Hue circular thumb (`26.dp`) scales `1f -> 1.38f` with `spring(0.62f, 420f)` and softens ring to `White 0.45f`. Linear scrubber grows half-height (`9.dp -> 14.dp`), stroke (`3.dp -> 4.8.dp`), with a `14.dp` translucent halo (`White 0.22f * lift`).

---

## 7. Vitro Liquid Glass Theme (Compose)

1. **Single strength slider (`LocalGlassTint`, `0f..1f`)**:
   - Drive blur, brightness, and tint globally from `rememberAppGlass`.
   - Base: `Glass.Clear` or `Glass.Regular`.
   - `blurRadius`: `(6f + glassTint * 10f).dp` (`clear`) or `(8f + glassTint * 14f).dp` (`regular`).
   - Shared tuning: `refractionHeight = 12.dp` (clear) / `14.dp` (regular), `refractionAmount = 24.dp` (clear) / `30.dp` (regular), `dispersion = 0.035f`, `saturation = 1.24f` (clear) / `1.32f` (regular), `brightness = 0.04f + glassTint * 0.04f` (dark, never negative) / `0.04f` (clear light) / `0.06f` (tinted light) / `0.08f + glassTint * 0.08f` (regular light), `highlightIntensity = 1.32f` dark / `1.18f` light.
   - Default tint: `White 0.06f + glassTint * 0.14f` dark; `White 0.22f + glassTint * 0.36f` regular light. Never apply `dimmed` inside glass buttons.
   - Dedicated **Liquid glass** settings card (separate from Appearance) with a `112.dp` `RoundedCornerShape(22.dp)` live preview over a multi-radial gradient showing a floating pill matched to the actual app (overlay alpha `0.16f + tint * 0.56f` dark / `0.24f + tint * 0.56f` light).
   - Light shadow: `shadowRadius = 8.dp` (`10.dp` tinted), `shadowOffset = 2.dp` (`3.dp` tinted), `shadowOpacity = 0.055f` (`0.09f` tinted).
2. **Backdrop & non-recursive rule**:
   - Wrap scrollable screens in `glassBackdrop(backdrop)` (`scrollEdgeEffect`: `Automatic` dark, `Soft` light) and set `LocalInsideGlassBackdrop = true` for children so nested surfaces never recursively blur.
   - Apply `glassEffectContainer()` to grouped floating icon rows and control bars.
   - Mount `GlassOverlayHost` / `GlassOverlayLayer` as a sibling **above** `glassBackdrop(backdrop)` (still inside `LocalGlassBackdrop`) so every popup, menu, dialog, and sheet samples the real backdrop. Never wrap Settings or overlay-launching screens in `LocalLiquidGlassEnabled provides false`.
3. **Pure black, surfaces, borders & shaders**:
   - Keep `LocalIsHighContrastDarkTheme = false` even in Pure Black mode with explicit tonal containers: `surfaceContainerLow = 0xFF0A0A0A`, `surfaceContainer = 0xFF121212`, `surfaceContainerHigh = 0xFF1A1A1A`, `surfaceContainerHighest = 0xFF222222`, `outline = 0xFF3A3A3A`.
   - Card tint: `surfaceContainerHigh.copy(alpha = 0.72f)` dark, `White.copy(alpha = 0.86f)` light.
   - Overlay tint (high enough opacity to prevent icon bleed-through behind text): `surfaceContainerHigh.copy(alpha = 0.62f + glassTint * 0.26f)` dark, `White.copy(alpha = 0.68f + glassTint * 0.24f)` light.
   - Inner cards/rows inside glass overlays: `White.copy(alpha = 0.08f)` dark / `White.copy(alpha = 0.62f)` light (`rememberGlassInnerColor()`).
   - Alpha hairline: `onSurface.copy(alpha = 0.12f)` dark / `0.10f` light.
   - Transparent `Scaffold`s inside backdrop containers must set `contentColor = MaterialTheme.colorScheme.onBackground`.
   - Top bar title beside a circular glass back button: `padding(start = 12.dp)`.
   - Floating glass menu max height: `(screenHeightDp - topSafeDp - bottomSafeDp).coerceAtLeast(240f)`.
   - Bottom alpha feathers in `glassBackdrop`: do them in the AGSL shader pass (`smoothstep(1.0 - clamp(feather, 0.0, 0.5), 1.0, uv.y)`), not `BlendMode.DstIn` / `saveLayer`.
   - Non-glass dialog fallback: always provide `LocalContentColor provides MaterialTheme.colorScheme.onSurface` and `surfaceContainerHigh` with `0.85.dp` `outlineVariant.copy(alpha = 0.35f)` border.
   - Unified `0.85.dp` top-lit specular rim (`Offset.Zero -> Offset(420f, 420f)`): dark `White 0.42f -> 0.14f -> 0.06f` (`0.46f` top stop for high-contrast cards); light `White 0.98f -> 0.45f -> Black 0.08f`.
4. **Animations**:
   - Dialog overlay: spring fade + scale `0.94f -> 1f` (`DampingRatioNoBouncy`, `stiffness = 440f`), dim `0.44f` dark / `0.22f` light.
   - Bottom sheet: use **Bouncy Bottom Sheet & Drag-to-Close** above.
   - Interactive glass buttons: `interactive = true` with shared `MutableInteractionSource`.
   - One-shot Lottie actions in menus/dialogs: dismiss from the Lottie completion callback (with double-tap guard), never a hardcoded coroutine `delay(...)`.

---

## 8. Screen Templates & Consistency (Compose)

### AppCard Style (Default Grouped & Content Cards)

Exact reusable card recipe with a **top-lit fading border** (visible on the top edge, fading softly out toward the bottom edge so the bottom side disappears cleanly into the surface):

- **Shape**: `RoundedCornerShape(22.dp)`.
- **Fill** (`Brush.verticalGradient`):
  - **Dark**: `surfaceVariant.copy(alpha = 0.16f)` (top) -> `surfaceVariant.copy(alpha = 0.06f)` (bottom).
  - **Light**: `surface` (top) -> `surface.copy(alpha = 0.85f)` (bottom).
- **Fading Border** (`1.dp`, `Brush.verticalGradient`):
  - **Dark**: `onSurface.copy(alpha = 0.28f)` (top, visible) -> `outlineVariant.copy(alpha = 0.08f)` (bottom, faded out).
  - **Light**: `Color.White.copy(alpha = 0.90f)` (top, visible) -> `outlineVariant.copy(alpha = 0.35f)` (bottom, faded out).
- Never use a flat uniform 4-sided solid border on these cards; always fade the border alpha from top to bottom with `Brush.verticalGradient`.

### About Page Layout

1. **Top bar & width cap**: Transparent glass top bar with circular glass back button; centered column (`widthIn(max = 760.dp)`, `horizontal = 14.dp`, `vertical = 12.dp`, `spacedBy(12.dp)`).
2. **Hero card (`RoundedCornerShape(24.dp)`, `horizontal = 18.dp, vertical = 20.dp`)**: Subtle radial accent glow (`primary 0.16f` dark / `0.10f` light) + `0.85.dp` alpha hairline (or `AppCard` border). Centered `62.dp` icon container (`RoundedCornerShape(18.dp)`, `accent 0.18f` dark / `0.12f` light, `6.dp` inner padding), bold `titleLarge` name, version capsule pill (`CircleShape`, `accent 0.18f` dark / `0.12f` light, `0.75.dp` accent border `0.32f` dark / `0.24f` light, `labelLarge` white dark / accent light), centered `bodySmall` description, `ConcentricPillButton` (`variant = Tonal`, `48.dp`, `fillMaxWidth(0.84f)`) with `Icons.Default.SystemUpdate` (`18.dp`) + **Check for updates** (spinner while checking), and `accent`-tinted `16.dp` `Info` icon + update hint row.
3. **Merged `Get involved` grouped card**: Bold `labelLarge` `primary` section label (`start = 6.dp, bottom = 8.dp`) over one card with 4 rows separated by aligned dividers (`start = 70.dp, end = 14.dp, height = 0.75.dp`, `onSurface 0.09f` dark / `0.08f` light). Each row uses a `46.dp` `RoundedCornerShape(14.dp)` accent tile with white `24.dp` icon, `titleSmall` semi-bold title, and `bodySmall` subtitle:
   1. **Source** (GitHub icon) -> repository URL.
   2. **Contact** (BugReport icon) -> Telegram/issue URL.
   3. **Support** (Favorite icon) -> **Support** glass bottom sheet.
   4. **License** (unique document icon `Description`, never reusing `Info`) -> **License** glass bottom sheet; trailing divider (`1.dp × 34.dp`, `outlineVariant`) + `© <Year>`.
4. **Support & License bottom sheets (`AppGlassBottomSheetOverlay`)**:
   - **Support**: bold `titleLarge`, inner `20.dp` card (`rememberGlassInnerColor()`, `0.85.dp` alpha hairline) with **UPI** (`ic_upi`), **PayPal** (`ic_paypal`), and **Ko-fi** (`ic_kofi`) rows using matching `46.dp` accent tiles and `70.dp`-inset dividers, plus full-width `48.dp` tonal `ConcentricPillButton` **Close** pill.
   - **License**: bold `titleLarge`, scrollable inner card (`heightIn(max = 380.dp)`) with full license text (`bodySmall`, `onSurfaceVariant`) and a `32.dp` bottom fade gradient when `scrollState.canScrollForward`, plus matching tonal **Close** pill.
5. **Footer**: Centered `Made with [22.dp animated heart] by <Author>` (`bodySmall`, `onSurfaceVariant`, `top = 32.dp, bottom = 24.dp`).

### Settings Icon Consistency & Uniqueness

1. **Matching tile everywhere**: Both Settings hub rows and sub-page rows use the exact same `46.dp` `RoundedCornerShape(14.dp)` container filled with the active accent color/brush and a centered `24.dp` **white** icon. Never mix translucent tinted squares on the hub with solid tiles on sub-pages.
2. **Zero duplicate icons**: Every icon in the Settings hub, sub-pages, and About rows must be unique (for example `Palette` for Appearance vs `FormatPaint` for Dynamic colors; `Info` for About vs `Description` for License). Verify the full icon list before finishing any Settings edit.
3. **Hub spacing & section headers**: Always leave `12.dp` spacing before trailing `>` chevrons on Settings hub rows, and use `MaterialTheme.colorScheme.primary` for section headers consistently.
4. **Concentric Icon Chip (trailing value indicator, optional)**: For Settings rows with a picker value (such as **App Theme**), ask the user first with a visual preview of trailing indicator styles (for example an inline interactive HTML preview) before picking one. When chosen, the concentric icon chip uses a soft accent pill (`primary 0.12f`, `CircleShape`, `padding(start = 4.dp, end = 10.dp, top = 3.dp, bottom = 3.dp)`) containing a nested `20.dp` `primary` circle with a `12.dp` white vector icon + `12.sp` `SemiBold` label + trailing `19.dp` chevron.
5. **Elastic Pill Switch**: Use a custom `52.dp × 30.dp` `CircleShape` switch (not a scaled-down default Material `Switch`) whose `24.dp` white thumb widens to `30.dp` on press (`spring(0.62f, 460f)`) and glides with `spring(0.60f, 380f)`.
6. **Theme Picker & Pure Black (optional)**: Ask the user before replacing an existing theme picker UI, and show visual preview options first. When using this layout, show `System`, `Light`, and `Dark` as a single 3-card row with hollow unselected rings (`#475569` on light previews, `White 0.68f` on dark/system previews) and a solid `primary` check circle + `2.dp` `primary` border when selected. Keep **Pure Black** as a separate toggle row shown only in dark mode.
7. **Status Pill Contrast**: Positive chips (`Allowed` / `Granted`) use `#15803D` text/icon on `14%` green (`#16A34A`) in light mode and `#4ADE80` on `22%` green in dark mode rather than low-contrast accent-on-accent pills.

### In-App Updater Design & Release Check (Compose)

Reuse this universal flow for GitHub-hosted app updates so every app behaves and looks consistent:

1. **Dialog states (all inside `GlassOverlayHost` with `AppGlassDialog`, `glassInnerColor()` inner cards, and `ConcentricGlassPill` actions)**:
   - **Update available**: App icon (`56.dp`, `16.dp` radius) + app name + short subtitle; summary card with `Your version -> Latest version`, `Size`, and `Released` date separated by an alpha hairline divider; scrollable `What's new` changelog card; preserved-data notice card; trailing `Not now` (neutral) and `Download` (primary) pills.
   - **Downloading update**: Leading icon tile (`48.dp`, `14.dp` radius) + title + subtitle; inner card with bytes downloaded/total + live `%`; `LinearProgressIndicator` (`height = 8.dp`, `CircleShape`, **`gapSize = 0.dp`**, **`drawStopIndicator = {}`** so no trailing dot appears); full-width `Cancel download` (neutral) pill.
   - **Ready to install**: Circular green check badge (`#30D158`), verified message, preserved-data notice card, `Later` (neutral) + `Install now` (primary) pills.
   - **Download failed**: Circular error badge (`#FF375F`), clear retry message, `Close` (neutral) + `Retry` (primary) pills.
2. **Instant GitHub release check logic**:
   - Check the release manifest (`app-release.json`) first with `Cache-Control: no-cache` and `Pragma: no-cache`.
   - Short-circuit on `UpToDate`: if the manifest returns `HTTP 200` and `version <= currentVersion`, return `null` immediately instead of falling through to the GitHub API.
   - Fall back to the GitHub Releases API only when the manifest returns `HTTP 404`, requiring non-draft, non-prerelease, newer semantic version, APK content type, and a valid `sha256:` digest.
   - Verify the downloaded APK's SHA-256 digest before marking the state `Ready` and launching the package installer.
