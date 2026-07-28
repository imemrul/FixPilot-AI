# Futuristic Design-System Specification

## Design Intent

FixPilot AI should feel like an AI-assisted operations command center for high-trust responders. The interface must project confidence, clarity, and control without looking like a generic admin template or a noisy cyberpunk dashboard.

## Tokens

### Color

- Background base: `#07111f`
- Background elevated: `#0d1728`
- Background glass: `rgba(17, 27, 45, 0.72)`
- Surface border: `rgba(108, 165, 255, 0.22)`
- Surface border strong: `rgba(53, 207, 255, 0.52)`
- Text primary: `#ebf2ff`
- Text secondary: `#a7b7d6`
- Text muted: `#6f83a8`
- Accent cyan: `#35cfff`
- Accent violet: `#7a7cff`
- Success: `#29d391`
- Warning: `#ffbe55`
- Danger: `#ff5d73`

### Typography

- UI sans: `Manrope, "Segoe UI", sans-serif`
- Mono: `"IBM Plex Mono", "SFMono-Regular", monospace`
- Heading weights: `600`, `700`
- Body line height: `1.5`

### Motion

- Micro transition: `180ms cubic-bezier(0.2, 0.8, 0.2, 1)`
- Panel transition: `220ms cubic-bezier(0.16, 1, 0.3, 1)`
- Reduced motion fallback: all transforms disabled

### Shape and Spacing

- Radius small: `10px`
- Radius medium: `16px`
- Radius large: `24px`
- Space scale: `4, 8, 12, 16, 24, 32, 48`

## Screen Principles

- Command center pages prioritize `Impact -> Evidence -> Cause -> Action -> Approval -> Result`.
- AI content must always be visually labeled and paired with confidence and evidence.
- Destructive actions must be visually separated from primary navigation.
- Logs, traces, versions, IDs, timestamps, and event names always use monospace styling.

## Components

- Incident severity pill
- Confidence meter
- Timeline rail
- Evidence card
- Approval gate panel
- Audit chain list
- Telemetry chart frame
- Service dependency node
- AI analysis hypothesis card

