# VoxNav UI Design System (MVP)

Date: 2026-04-26  
Scope: Mobile app visual language for web-only MVP

## 1. Design Principles
- Browser-first and content-first layout.
- Calm, high-clarity visual hierarchy.
- Voice interaction must be visually explicit at all times.
- High-impact actions must be unmistakable before execution.
- Accessibility-first interaction for low-vision and mobility-impaired users is mandatory.

## 2. Brand Visual Direction
System name: Ocean Signal

Core identity:
- Clean surfaces.
- Strong blue trust anchor.
- Teal voice-assistant signature.
- Minimal warm accent for guidance.

## 3. Color Tokens
Brand:
- `brand.primary = #0F6FFF`
- `brand.secondary = #12B3A6`
- `brand.accent = #FF8A00`

Neutrals:
- `bg.canvas = #F8FAFC`
- `bg.surface = #FFFFFF`
- `border.default = #E2E8F0`
- `text.primary = #0F172A`
- `text.secondary = #475569`
- `text.muted = #64748B`

Semantic:
- `semantic.success = #16A34A`
- `semantic.warning = #D97706`
- `semantic.error = #DC2626`
- `semantic.info = #0284C7`

Sensitive mode:
- `sensitive.banner = #B91C1C`
- `sensitive.bannerText = #FFFFFF`

Voice signature gradient:
- `voice.gradient.start = #0F6FFF`
- `voice.gradient.end = #12B3A6`

## 4. Usage Rules
- Primary CTA always uses `brand.primary`.
- A single dominant CTA color per screen.
- Brand accent usage stays below 5% of visible area.
- High-risk actions never use brand primary as final warning color.

## 5. Typography
- Display/headline: `Sora`
- Body/UI text: `Manrope`
- Mono/system diagnostic text: `JetBrains Mono`

Scale:
- `h1 = 28/34 semibold`
- `h2 = 22/28 semibold`
- `h3 = 18/24 semibold`
- `body = 16/24 regular`
- `caption = 13/18 medium`

## 6. Spacing and Shape
- Spacing scale: `4, 8, 12, 16, 20, 24, 32`.
- Corner radii: `10` (inputs), `14` (cards), `18` (modals), `22` (voice bar).
- Card shadow: soft single shadow only, no stacked glow effects.
- Minimum primary action height: `56`.

## 7. Core Component Set
- Top browser bar.
- WebView container.
- Voice command bar.
- Agent response panel.
- Approval modal.
- Sensitive mode banner and lock indicator.

## 8. Motion
- Page load transition: 180ms ease-out.
- Voice state pulse: 1200ms infinite while listening.
- Modal in/out: 160ms ease-in-out.
- No decorative animation on critical confirmations.

## 9. Accessibility Baseline
- Minimum text contrast: WCAG AA.
- Tap targets minimum: 56x56.
- Voice state and sensitive mode always represented with text and icon.
- Color is never the only state indicator.
- Default text sizing prioritizes readability over density.
- Critical actions must be reachable with one hand in the bottom zone.
- Every critical state change must have screen-reader announcement text.
- Every critical confirmation must have spoken equivalent content.
- No essential action may depend on hidden gestures.
