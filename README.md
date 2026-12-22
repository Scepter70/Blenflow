# BLENFlow AI
AI-assisted client operations for BLEN Consult (Team Zhero, ATF Challenge). Licensed under Apache 2.0.

## What it does
- Public enquiry form (with consent) feeding a private founder dashboard
- Email-code login for approved founders only
- AI reply drafts (Groq) grounded in the founder's approved business facts; every reply needs human approval
- Follow-up and consultation tracking, one-click Gmail compose and Google Calendar links
- Business "digital twin": event-driven activity feed, pipeline by stage, bottleneck detection (unanswered over 24h, overdue follow-ups), and a what-if calculator
- Success-indicator dashboard (capture rate, follow-ups not overdue, estimated admin time saved), pipeline and topic charts
- Search and filter clients, delete a client, load or remove sample data
- CSV export

## Stack and hosting
Static HTML/CSS/JS on GitHub Pages (always on). Supabase: Postgres with Row Level Security, email-code auth, and one Edge Function (`ai-reply`) that holds the Groq key. No keys are in this repo.

## Setup
1. Create a Supabase project and run `setup-v2.sql` (plus the `workspaces` table from the earlier setup).
2. Deploy `supabase/functions/ai-reply/index.ts` and set the secret `GROQ_API_KEY`.
3. Put the project URL and publishable key in `config.js`.
4. Serve the folder: `python3 -m http.server 8000`.

## Known limits
No automatic email sending (replies open in Gmail for the founder to send), no calendar sync, one founder workspace per account, keyword (not vector) retrieval.
