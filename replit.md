# LUMI Concierge Website

## Overview
LUMI Concierge is a marketing website for an AI-powered hospitality platform aimed at boutique hotels and luxury apartments in Malta. It showcases AI concierge services (LUMI), online check-in, and staff dashboard management tools (AURA Manager). The site's primary purpose is to market these features, provide pricing information, list integration partners, and facilitate demo bookings, all while ensuring full GDPR compliance.

## User Preferences
- Elegant, artistic design for boutique hospitality
- Warm brown/beige color palette (#f5ede3, #3d2817, #8b7355) - NO gold/yellow/blue colors
- Aboreto font for headings (sophisticated, artistry)
- Focus on personalized service and local expertise
- Simplified, user-friendly legal content (not overly technical)
- **Multilingual Support**: Language selector in header with 7 languages (English, Italian, French, Polish, German, Greek, Spanish)
- No "Crafted in Malta" footer branding
- Public header shows only customer-facing navigation (internal tools like Housekeeping, Settings, Manager Dashboard are hidden from public view but accessible via direct URL)

## System Architecture

### UI/UX Decisions
The website features a professional, elegant, and sophisticated design with a warm brown/beige color palette (#f5ede3, #3d2817, #8b7355) and Aboreto font for headings. It is mobile-first and fully responsive, incorporating a full viewport hero section with Valletta panoramic background, subtle zoom animations on scroll and load, dark brown overlay for text readability, text shadows, and elegant CTA button. 

**Homepage Sections Flow**: Hero → **Talk to Lumi (Interactive AI Demo)** → **What You Can Ask Lumi (Suggestion Cards)** → Introduction (explaining what Lumi does) → Mobile Showcase (Lumi in Your Guest's Pocket) → Why Hotels Choose Lumi (three reason cards with scroll animations) → Features → Integrations & Compatibility (tech-luxury gradient) → Contact form.

**Mobile Showcase Section "Lumi in Your Guest's Pocket"**: Positioned after Introduction and before Why Hotels Choose Lumi, this elegant visual section showcases the mobile guest experience. Features two-column layout with descriptive text on the left (three paragraphs about effortless access, 24/7 pocket concierge, and no-app experience) and a sophisticated phone mockup on the right. The phone visual uses a brown gradient frame (#3d2817 to #8b7355) with white screen content displaying "Welcome to Lumi" and three feature cards (Check-In & Welcome, 24/7 Voice & Chat, Local Recommendations). Includes beige gradient background (#faf8f3 to #f5ede3), shadow/reflection effect under the phone, and Framer Motion scroll-triggered animations (text slides from left, phone fades from bottom). All styling adheres to strict brown/beige palette with NO gold/yellow/blue colors.

**Join Lumi Section**: The final CTA section before the footer, redesigned with title "Join Lumi — Redefine the Guest Experience" and elegant messaging about hospitality evolution. Features two prominent CTA buttons (Book a Demo with dark brown background, Talk to Our Team with dark brown outline) linking to info@lumi-intelligence.com, optional direct email link, and closing quote: "Lumi isn't just technology — it's the quiet intelligence behind unforgettable stays" with medium brown top border separator.

Navigation is customer-focused, with internal tools accessible only via direct URL.

### Technical Implementations
The frontend is built with React and TypeScript, styled with Tailwind CSS, and uses Wouter for routing and TanStack Query for data fetching. **Full i18n support for 7 languages** (English, Italian, French, Polish, German, Greek, Spanish) with elegant language selector in header - styled with brown/beige palette, no emojis. Translation system uses LanguageContext with React Context API. The Express.js backend, also in TypeScript, handles API endpoints for contact forms, and voice functionalities utilizing OpenAI's Whisper, GPT-4, and TTS. Data is persisted using `localStorage` for certain features and a PostgreSQL database for guest records. Cross-tab communication uses the BroadcastChannel API with a polling fallback.

### Feature Specifications
The website includes a core marketing landing page with elegant section flow, interactive AI-powered demos, a pricing page with Malta-optimized tiers and advanced AI capabilities, an integrations page, and GDPR-compliant legal pages. Key features include:
- **Talk to Lumi Interactive Demo**: Real-time AI-powered voice conversation demo positioned at top of homepage right after hero section. Uses OpenAI GPT-4 for natural, context-aware conversations in all 7 languages with intelligent responses using elegant "Mr. Laurent" personalization (Signor Laurent, Monsieur Laurent, Herr Laurent, etc.). Features voice playback using OpenAI TTS (text-to-speech, alloy voice at 1.1x speed, tts-1-hd model) so guests can hear Lumi's sophisticated 5-star hotel responses. **Integrated with Temporal Mastery™**: AI responses now include personalized recommendations based on recent forecast insights (occupancy trends, seasonal patterns) fetched from completed forecast jobs and naturally woven into conversations by GPT-4. Includes elegant brown/beige design, simple chat interface with text input, send button, voice input button, processing states, and Volume2 icon indicating when Lumi is speaking. Fallback keyword matching for offline scenarios. Clean, focused interface without visual distractions.
- **What You Can Ask Lumi Section**: Grid of 6 suggestion cards positioned immediately after the Talk to Lumi demo, showing example questions with Lucide icons (Clock, Coffee, Sparkles, Waves, Utensils, Car). Each card displays a topic title and sample question in the current language. Features Framer Motion scroll animations, light beige background (#faf8f3), white cards with subtle borders, and full multilingual support.
- **Online Check-In/Check-Out**: Forms for guests with data validation, PostgreSQL integration for guest records, and personalized welcome links.
- **Housekeeping Request**: Guests can submit service requests.
- **Interactive Voice AI Demo**: Real-time conversation with LUMI using OpenAI, with intelligent service request detection routed to the manager dashboard.
- **Voice Concierge Settings**: Dashboard for managers to customize LUMI's voice and greeting.
- **Manager Dashboard**: Staff can view and manage guest submissions (check-ins, check-outs, requests) with real-time updates and completion tracking.
- **Auto-Notification System**: Real-time guest notifications via BroadcastChannel API when staff complete AI concierge requests, with TTS playback.
- **WhatsApp Notifications**: Twilio integration for guest welcome messages and staff alerts/confirmations for requests.
- **WhatsApp AI Concierge**: AI-powered responses to guest queries via WhatsApp using OpenAI GPT-4.
- **Guest Welcome Screen**: Personalized, mobile-optimized guest interface displaying details, quick access cards (Wi-Fi, digital key), concierge chat, and local attractions, with token-based security and session persistence.
- **Ethical AI Guardian™**: Enterprise-grade responsible AI system ensuring ethical, sustainable, and inclusive recommendations. Features comprehensive admin dashboard at `/ethical-guardian` for monitoring ethical scores, managing sustainability certifications, and tracking inclusivity features. Guest-facing transparency badges (Sustainable, Inclusive, Fair) display below AI recommendations when thresholds are met (sustainability≥0.8, inclusivity≥0.8, fairness≥0.9). System includes bias detection, sustainability scoring using verified eco-certifications, and inclusivity validation based on accessibility ratings. All evaluations are logged in PostgreSQL for audit trails and continuous improvement. Integrates synchronously with TalkToLumi to provide real-time ethical transparency without compromising user experience.
- **Temporal Mastery™**: AI-powered time-series forecasting system for demand prediction, staffing optimization, and personalized guest recommendations. Features Python FastAPI microservice using Facebook Prophet and ARIMA models for occupancy, revenue, bookings, ADR (average daily rate), and cancellation forecasts. Production-ready architecture includes pg-boss PostgreSQL job queue for async processing, fault-tolerant initialization, smart retry logic (terminal vs transient errors), and null-safe database queries. Admin dashboard at `/temporal-mastery` visualizes forecast jobs with status tracking, Recharts line charts showing predicted values with confidence intervals (80%), and detailed period-by-period predictions. Database schema includes historical_metrics (time-series data with composite indexes), forecast_jobs (async task tracking with UUID IDs), and forecast_outputs (predictions with period boundaries). Calendar-aware period boundaries using pandas DateOffset ensure proper month/week handling. API endpoints at `/api/forecasts/*` support job creation, status checking, results retrieval, and sample data generation for testing. **Deployment Note**: Python forecasting service requires persistent execution - see TEMPORAL_MASTERY_DEPLOYMENT.md for configuration options (modify .replit workflow, add second workflow, or use process manager).

### System Design Choices
The project employs a client-server architecture. Zod schemas are used for form validation, and shadcn/ui components provide a consistent UI. The application is designed for Replit deployment on port 5000.

## External Dependencies
- **PostgreSQL Database**: Stores guest records, check-in/out dates, contact info, room numbers, and access tokens.
- **OpenAI API**: Used for Whisper (speech-to-text), GPT-4 (AI chat), and TTS (text-to-speech).
- **Twilio WhatsApp API**: For WhatsApp notifications and AI concierge functionality.
- **Stripe, PayPal**: Payment integration partners.
- **Cloudbeds, Mews, RoomRaccoon, Oracle Hospitality**: Property Management System (PMS) integration partners.
- **WhatsApp Business, Booking.com Messaging**: Communication platform integration partners.
- **Salto Systems, Dormakaba**: Smart access integration partners.
- **Google Maps Platform, TripAdvisor**: Local services integration partners.

## Internal Management Tools
- **Hotel Leads CRM** (`/hotel-leads`): Admin interface for tracking potential hotel clients. Features complete CRUD operations for managing hotel prospects with fields for hotel name, country, city, email, website, contact person, status (New, Contacted, Interested, Not Interested), and notes. Built with PostgreSQL backend, validated forms, and table view with inline editing/deletion.
- **Temporal Mastery Dashboard** (`/temporal-mastery`): Admin interface for AI-powered forecasting and demand prediction. Displays forecast job list with status filters (pending, running, completed, failed) and metric filters (occupancy, revenue, bookings, ADR, cancellations). Features Recharts visualization showing predicted values with confidence intervals, detailed predictions table with period start/end dates, and elegant brown/beige design matching site palette. Job orchestration handled by pg-boss (PostgreSQL-based queue), Python forecasting service running Prophet/ARIMA models, and complete API layer for job management.

## Future Roadmap
See `ROADMAP.md` for upcoming features and planned enhancements, including:
- **Lumi Vision™**: Augmented Reality/VR experience for immersive hotel tours and room customization (planned feature)