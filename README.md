# AI-Based Resume Analyzing & Job Matching System

VT Internship project (B.Tech CSE). A web app that reads a resume, extracts skills, scores it,
compares it with a job role and produces a downloadable report.

**Live demo:** `https://<your-username>.github.io/<repo-name>/` (after the steps below)

## Features (from the project PPT)
- Upload a PDF / DOCX / TXT resume, or paste the text
- Resume score based on completeness and keywords
- Skill detection (technical and soft skills)
- Job match % against 6 built-in roles or your own pasted job description
- Missing keywords and recommendations
- Downloadable analysis report (.txt)

## How it works
Upload -> Extract text (pdf.js / mammoth.js) -> Analyze (keyword + regex NLP) -> Match with job skills -> Score -> Report

Score = 70% resume completeness + 30% job match. Completeness is out of 100:
sections 45, contact details 15, skill coverage 20, impact 15, length 5.
All logic is in the `analyze()` function in `index.html`.

## Run locally
Open `index.html` in a browser, or run `python -m http.server` in this folder and visit `http://localhost:8000`.

## Put it on GitHub and make it live
1. Create a new repository on github.com (for example `ai-resume-analyzer`).
2. Upload `index.html`, `README.md` and the `database` folder (or use `git add . && git commit -m "Initial commit" && git push`).
3. Go to **Settings -> Pages**. Under **Build and deployment**, choose **Deploy from a branch**, branch **main**, folder **/ (root)**, then **Save**.
4. After about a minute the site is live at the link shown on that page.

## Why no PHP on GitHub?
The PPT suggests PHP + MySQL. GitHub Pages only hosts static files, so this version does the analysis in the browser
with JavaScript and needs no server. Your resume never leaves your device.
`database/schema.sql` holds the MySQL tables from slide 10 if you later add a PHP backend (login, saved history, admin) on XAMPP.

## Project structure
```
index.html           App: interface + NLP/matching logic
database/schema.sql  Optional MySQL tables (users, resumes, jobs, analyses)
README.md
```

## Limitations
- Scanned (image-only) PDFs have no text layer; paste the text instead.
- Matching is keyword-based, so it finds listed skills only (see `SKILLS` in `index.html` to add more).
