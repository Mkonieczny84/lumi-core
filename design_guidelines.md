# LUMI Concierge Design Guidelines

## Design Approach

**Selected Approach:** Reference-Based (SaaS/Hospitality Fusion)
Drawing inspiration from leading hospitality tech platforms (Airbnb's approachability + Linear's precision + Stripe's professionalism), creating a design that communicates trust, innovation, and warmth for boutique hotel operators in Malta.

**Design Principles:**
- Professional yet approachable - balancing corporate credibility with Mediterranean warmth
- Clear value communication - hoteliers need to understand benefits immediately
- Trustworthy and modern - AI can feel cold, design should feel helpful and human

---

## Core Design Elements

### A. Color Palette

**Primary Colors:**
- **Indigo/Purple** (246 80% 60%) - Primary brand color, conveys innovation and trust
- **Deep Indigo** (243 75% 59%) - Hover states and emphasis
- **Soft Gray** (220 13% 98%) - Section backgrounds, breathing room

**Neutrals:**
- **Charcoal** (0 0% 13%) - Primary text
- **Mid Gray** (0 0% 45%) - Secondary text
- **Light Gray** (220 13% 91%) - Borders, subtle dividers
- **White** (0 0% 100%) - Cards, primary backgrounds

**Accent (Minimal Use):**
- **Warm Amber** (38 92% 50%) - Success states, CTA highlights (use sparingly for Mediterranean warmth)

### B. Typography

**Font Family:** Inter (via Google Fonts CDN)
- **Headings:** 
  - H1: 48px (3rem) / font-bold / tracking-tight
  - H2: 36px (2.25rem) / font-semibold / tracking-tight
  - H3: 24px (1.5rem) / font-semibold
- **Body:** 16px (1rem) / font-normal / leading-relaxed
- **Small Text:** 14px (0.875rem) / font-normal / text-gray-600
- **Button Text:** 16px / font-semibold

### C. Layout System

**Spacing Units:** Use Tailwind units of 2, 4, 6, 8, 10, 12, 16, 20 primarily
- **Section Padding:** py-20 (desktop), py-12 (mobile)
- **Component Spacing:** gap-8 to gap-12 for grids
- **Container Max-Width:** max-w-7xl for full sections, max-w-5xl for content-focused areas
- **Card Padding:** p-8 (desktop), p-6 (mobile)

### D. Component Library

**Navigation:**
- Fixed header with subtle shadow (shadow-sm)
- Logo + text lockup on left
- Horizontal nav links (hidden on mobile, visible md:flex)
- Clean, minimal with hover:text-indigo-600 transitions

**Hero Section:**
- Centered layout with max-w-3xl content area
- Large headline (text-5xl) with subheadline (text-lg)
- Primary CTA button with shadow-soft elevation
- Supporting text below CTA (small, gray)
- Dashboard/product screenshot with rounded corners and shadow (mt-12)

**Feature Cards (3-column grid):**
- Icon (h-14) centered above content
- Bold heading (text-xl font-semibold)
- Gray descriptive text (text-gray-600)
- Equal height cards with text-center alignment
- Grid: grid-cols-1 md:grid-cols-3 gap-10

**How It Works Cards:**
- White background cards (bg-white) on gray section (bg-gray-50)
- Rounded corners (rounded-xl) with shadow-soft
- Numbered steps in heading
- Padding p-6 to p-8
- 3-column grid on desktop

**Pricing Cards:**
- Border cards (border rounded-xl p-8)
- Featured tier with border-2 border-indigo-500 and shadow-soft
- Large price display (text-4xl font-bold) with /mo suffix
- Bulleted feature list (space-y-2, text-sm)
- 3-column grid on desktop, stack on mobile

**Contact Form:**
- 2-column grid on desktop (md:grid-cols-2)
- Full-width textarea (md:col-span-2)
- Rounded inputs (rounded-lg) with border and padding p-3
- Primary button spans full width on submit

**Buttons:**
- Primary: bg-indigo-600, text-white, rounded-lg, px-6 py-3, font-semibold
- Hover: bg-indigo-700 transition
- Shadow: shadow-soft for elevation on hero CTAs

**Footer:**
- Centered, minimal (py-10)
- Border-top separator
- Small gray text with copyright

### E. Shadows & Elevations

- **shadow-soft:** 0 8px 28px rgba(0,0,0,0.08) - for cards and hero elements
- **shadow-sm:** Subtle header shadow
- **shadow-lg:** For modals or overlays (if needed)

### F. Images

**Hero Image:**
- Dashboard screenshot showcasing the LUMI interface
- Placement: Below hero text with mt-12 spacing
- Treatment: Rounded corners (rounded-lg), shadow-soft, centered
- Dimensions: w-11/12 md:w-3/4 for responsive sizing

**Feature Icons:**
- SVG icons from a consistent library (Heroicons recommended)
- Height: h-14
- Placement: Centered above each feature card
- Filenames referenced: icon-concierge.svg, icon-checkin.svg, icon-dashboard.svg

**Optional Section Images:**
- Consider adding lifestyle photos of boutique hotels in Malta for authenticity
- Guest using phone for check-in (How It Works section)
- Hotel staff using dashboard (testimonial or social proof area)

### G. Responsive Behavior

- **Mobile-First:** Stack all multi-column grids to single column
- **Breakpoints:** Use md: (768px) and lg: (1024px) primarily
- **Navigation:** Hamburger menu for mobile (implement mobile menu drawer)
- **Typography Scale:** Reduce heading sizes by ~20% on mobile (e.g., text-4xl → text-3xl for H1)
- **Padding:** Reduce section padding on mobile (py-20 → py-12)

### H. Animations

**Minimal, Purposeful Only:**
- Button hover transitions (0.2s ease)
- Link hover color changes (subtle)
- NO scroll animations, parallax, or excessive motion
- Focus on instant, responsive interactions

---

## Additional Recommendations

**Trust Signals:**
- Add "Trusted by X hotels in Malta" near hero CTA
- Include small logos of hotel partners if available (grayscale, subtle)

**Social Proof:**
- Consider brief testimonial section with hotel owner quotes
- Keep it concise - 1-2 testimonials maximum

**Clarity Over Cleverness:**
- This is B2B SaaS - hoteliers need clear value propositions
- Every section should answer "What's in it for my hotel?"
- Avoid jargon, focus on benefits (time saved, revenue increased, guests happier)