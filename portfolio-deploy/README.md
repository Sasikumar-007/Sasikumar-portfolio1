# Sasikumar B — Portfolio Deployment Guide

## Step 1: Setup Supabase Database (2 minutes)

1. Go to https://supabase.com/dashboard/project/hbiwdyktdcgowwisjlst
2. Click **SQL Editor** in the left sidebar
3. Click **New Query**
4. Open `supabase-setup.sql` from this folder
5. Paste the entire contents and click **Run**
6. You should see a result table showing 3 tables with 0 rows ✓

## Step 2: Deploy to Vercel (2 minutes)

### Option A — Vercel Dashboard (Easiest)
1. Go to https://vercel.com/sasikumar-bs-projects
2. Click **Add New → Project**
3. Click **Deploy** under "Deploy without a Git repository"  
   OR drag-and-drop this entire folder
4. Done! Vercel gives you a live URL instantly.

### Option B — Vercel CLI
```bash
npm install -g vercel
cd portfolio-deploy
vercel --prod
```
When prompted:
- Link to existing project? → **No** (first time) or **Yes** (if already created)
- Project name: `sasikumar-portfolio`
- Which directory: `.` (current)

## Files in this folder

| File | Purpose |
|------|---------|
| `index.html` | Complete portfolio (all-in-one) |
| `vercel.json` | Vercel deployment config |
| `supabase-setup.sql` | Run once in Supabase SQL Editor |

## What Supabase powers on the portfolio

| Feature | Table |
|---------|-------|
| Contact form submissions | `contacts` |
| Page visit tracking | `visitors` |
| Live message count (hero stats) | `contacts` COUNT |
| Today's visitor badge (bottom-right) | `visitors` COUNT |

## View your data

Go to https://supabase.com/dashboard/project/hbiwdyktdcgowwisjlst/editor

- **contacts** — every message sent through your portfolio
- **visitors** — every visit with device type and referrer

## Emails

Every contact form submission does two things:
1. Saves to Supabase `contacts` table
2. Opens Gmail compose to sasikumarblogger@gmail.com (CC: 2416104@saec.ac.in)
