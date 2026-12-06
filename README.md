# BLENFlow AI
Client operations workspace with email-code login and saved records (Streamlit + Supabase + Groq).

## Setup
1. Supabase: create a free project. SQL Editor: run setup.sql.
2. Gmail: turn on 2-Step Verification, then create an App Password.
3. Supabase Authentication > SMTP settings: enable custom SMTP.
   Host smtp.gmail.com, port 587, username and sender: your Gmail, password: the App Password.
4. Supabase Authentication > Email templates: in BOTH "Confirm signup" and "Magic Link",
   put this in the body:  Your code is {{ .Token }}
5. Upload app.py, requirements.txt, README.md and .streamlit/config.toml to GitHub.
6. share.streamlit.io: deploy app.py. In Secrets add:

       SUPABASE_URL = "https://YOUR-PROJECT.supabase.co"
       SUPABASE_KEY = "publishable (anon) key"
       GROQ_API_KEY = "your Groq key"

Never use the Supabase secret / service_role key. Never upload keys to GitHub.

## Limits
Each account has its own private workspace. No automatic emails to clients, calendar
sync or public enquiry form. Reloading the page signs you out; saved records remain.
