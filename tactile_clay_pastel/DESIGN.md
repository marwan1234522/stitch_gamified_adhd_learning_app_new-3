---
name: Tactile Clay Pastel
colors:
  surface: '#f8f9ff'
  surface-dim: '#ccdbf3'
  surface-bright: '#f8f9ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#eff4ff'
  surface-container: '#e6eeff'
  surface-container-high: '#dce9ff'
  surface-container-highest: '#d5e3fc'
  on-surface: '#0d1c2e'
  on-surface-variant: '#464554'
  inverse-surface: '#233144'
  inverse-on-surface: '#eaf1ff'
  outline: '#767586'
  outline-variant: '#c7c4d7'
  surface-tint: '#494bd6'
  primary: '#4648d4'
  on-primary: '#ffffff'
  primary-container: '#6063ee'
  on-primary-container: '#fffbff'
  inverse-primary: '#c0c1ff'
  secondary: '#00668a'
  on-secondary: '#ffffff'
  secondary-container: '#40c2fd'
  on-secondary-container: '#004d6a'
  tertiary: '#825100'
  on-tertiary: '#ffffff'
  tertiary-container: '#a36700'
  on-tertiary-container: '#fffbff'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#e1e0ff'
  primary-fixed-dim: '#c0c1ff'
  on-primary-fixed: '#07006c'
  on-primary-fixed-variant: '#2f2ebe'
  secondary-fixed: '#c4e7ff'
  secondary-fixed-dim: '#7bd0ff'
  on-secondary-fixed: '#001e2c'
  on-secondary-fixed-variant: '#004c69'
  tertiary-fixed: '#ffddb8'
  tertiary-fixed-dim: '#ffb95f'
  on-tertiary-fixed: '#2a1700'
  on-tertiary-fixed-variant: '#653e00'
  background: '#f8f9ff'
  on-background: '#0d1c2e'
  surface-variant: '#d5e3fc'
typography:
  headline-xl:
    fontFamily: Quicksand
    fontSize: 36px
    fontWeight: '700'
    lineHeight: 44px
  headline-xl-mobile:
    fontFamily: Quicksand
    fontSize: 26px
    fontWeight: '700'
    lineHeight: 32px
  headline-lg:
    fontFamily: Quicksand
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
  headline-sm:
    fontFamily: Quicksand
    fontSize: 18px
    fontWeight: '600'
    lineHeight: 24px
  body-lg:
    fontFamily: Nunito Sans
    fontSize: 16px
    fontWeight: '500'
    lineHeight: 24px
  body-md:
    fontFamily: Nunito Sans
    fontSize: 14px
    fontWeight: '500'
    lineHeight: 20px
  label-md:
    fontFamily: Quicksand
    fontSize: 14px
    fontWeight: '700'
    lineHeight: 18px
    letterSpacing: 0.02em
  label-sm:
    fontFamily: Quicksand
    fontSize: 12px
    fontWeight: '700'
    lineHeight: 16px
    letterSpacing: 0.03em
rounded:
  sm: 0.5rem
  DEFAULT: 1rem
  md: 1.5rem
  lg: 2rem
  xl: 3rem
  full: 9999px
spacing:
  gutter: 1rem
  gutter-md: 1.5rem
  margin: 1rem
  margin-md: 2rem
  space-xs: 0.375rem
  space-sm: 0.75rem
  space-md: 1.25rem
  space-lg: 1.75rem
  space-xl: 2.5rem
---

## Brand & Style

This design system is engineered specifically for neurodiverse young learners, with a primary focus on children with ADHD. Rooted in tactile, sensory-friendly claymorphism and restorative design principles, the visual language minimizes cognitive friction while delivering instant, rewarding feedback. 

### Core Ethos & Personality
- **Sensory Soothing:** Avoids harsh strobes, high-saturation neon alerts, or jarring sharp edges. The visual world uses marshmallow-soft contours and gentle ambient backdrops that keep cortisol levels low and attention steady.
- **Physical & Chunky Tactility:** Every interactive card and control looks like sculptable clay or smooth silicone. Buttons carry tangible depth that compresses when tapped, satisfying the need for direct kinesthetic feedback.
- **Low Cognitive Load through Visual Chunking:** Complex educational workflows are compartmentalized into distinct, color-coded floating modules. Micro-goals, streaks, and progress indicators are presented one clear step at a time to prevent sensory overload and executive dysfunction paralysis.
- **Celebratory & Uplifting:** Progress is rewarded with friendly 3D tokens, warm stars, and bouncy animations that trigger healthy dopamine loops without creating compulsive distraction.

## Colors

The palette balances soothing low-arousal canvas backgrounds with accessible, high-contrast foreground interactive anchors:

### Sensory Foundation Canvas
- **Soft Lilac:** `#EDE9FE` — Used for main backdrop ambient tints and reward headers.
- **Baby Blue:** `#E0F2FE` — Used for quiet lesson modules and calming reading spaces.
- **Gentle Mint:** `#D1FAE5` — Reserved for achievement panels, active streaks, and completed challenges.
- **Warm Apricot:** `#FFEDD5` — Soft highlight tone for exploratory topics, badges, and warm greetings.

### Functional Interactive Colors
- **Primary Interactive (Indigo Toy):** `#6366F1` — Drives primary chunky pill buttons, active tab indicators, and progress bars.
- **Secondary Accent (Sky Blue):** `#38BDF8` — Secondary action surfaces, lesson navigation arrows, and focus chips.
- **Celebratory Accent (Gold Honey):** `#F59E0B` — Stars, cups, streak flames, and gamified progress coins.
- **High-Contrast Text Neutral (Slate Plum):** `#1E1B4B` (Heading black-indigo) and `#475569` (Body slate) — Ensures WCAG AAA readability on pastel surfaces without the harsh glare of pure `#000000`.
- **Card Clay Base:** `#FFFFFF` with low-opacity gradient overlays (`rgba(255, 255, 255, 0.85)`).

## Typography

Typography prioritizes legibility for dyslexic and ADHD readers through rounded terminal letterforms, generous x-heights, and distinct character shapes.

- **Headlines (Quicksand):** Round, organic shapes that feel inherently non-threatening, encouraging, and friendly. Bold weights are standard to create an unambiguous typographic hierarchy.
- **Body & Instructional Copy (Nunito Sans):** Highly legible, humanist geometry with soft edges that facilitate fluid eye-tracking without visual vibration.
- **Labels & Microcopy (Quicksand):** Slightly expanded tracking prevents word crowding in pill buttons and status tags.

## Elevation & Depth

Depth in this system is tactile, puffy, and claymorphic rather than ethereal or flat. Elements appear as squeezable, touch-friendly physical toys resting on comfortable cushions.

### Depth Archetypes
- **Claymorphic Surfaces:** Achieved through dual-source lighting:
  - An inner top-left white specular gleam (`inset 2px 3px 4px rgba(255, 255, 255, 0.9)`).
  - An inner bottom-right shadow (`inset -3px -4px 6px rgba(99, 102, 241, 0.08)`).
  - An outer diffused drop shadow tinted with the card's local theme hue (`0 12px 24px -6px rgba(99, 102, 241, 0.15)`).
- **Pressed Button State:** Interactive pills compress vertically: the outer shadow collapses to `0 2px 4px rgba(0, 0, 0, 0.1)` and an inner shade simulates downward travel.
- **Floating Celebrations:** Modals and reward chips float on an elevated layer using a soft ambient veil (`0 20px 40px -10px rgba(79, 70, 229, 0.2)`).

## Shapes

Roundedness is set to Level 3 (Pill-shaped & ultra-curved). Sharp corners evoke caution and visual anxiety; full curves convey playfulness, comfort, and security.

- **Buttons & Chips:** Full pill radius (`9999px`).
- **Feature & Lesson Cards:** `24px` to `32px` corner radii (`rounded-xl` to `rounded-2xl`).
- **Progress Trackers:** Fully rounded capsules that encase fluid, squishy progress bars.
- **3D Graphic Containers:** Circular and pebble-shaped cutout windows.

## Components

### Chunky Pill Buttons
- **Primary:** Saturated indigo/violet background with a pill radius, white bold text, an inner top gleam, and a 3D bottom bevel (`border-b-4 border-indigo-700`).
- **Secondary:** Milk-white surface with an indigo or sky-blue icon/label and a gentle clay drop shadow.
- **Icon Buttons:** Circular 52px floating pods with centered 3D illustrated glyphs.

### Tactile Cards & Activity Blocks
- **Card Anatomy:** Pure white or soft pastel surface tint with 24px rounded corners, 20px internal padding, and a prominent 3D mascot or illustrative badge on the left/right.
- **Status Strips:** Soft progress bar nestled at the bottom of the card showing unambiguous step metrics (e.g., "3/5 Lessons").

### Gamified Filter Chips
- Capsule-shaped toggle filters. The active chip shifts from white to solid indigo or sky blue with white bold text, while inactive chips remain marshmallow-white with subtle grey borders and low-profile clay drop shadows.

### Chunky Gamified Navigation Bar
- A floating bottom navigation pill with a translucent white background, housing large bouncy icon buttons. Active tabs are framed by a pill-shaped pastel highlight and a micro bounce animation.

### Celebratory Progress Indicators
- Linear progress tracks feature a chunky 16px capsule trough with a pill slider topped by a friendly mascot star or floating numerical bubble.
- Achievement badges appear as multi-layered circular clay tokens with gold metallic rim gleams and floating reward ribbons.