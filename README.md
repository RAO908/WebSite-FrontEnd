# Packaging App (React + Vite + Tailwind) - v2

This project replicates the look & feel of the packaging-app example and includes:
- Responsive header with mobile navigation (hamburger)
- Easy color configuration via `colors.json` (paste exact hexes)
- Vite + Tailwind setup

## Set exact colors
Edit `colors.json` and set the exact hex values for `brand1`, `brand2`, `bg`, and `muted`. Then (optional):
```
./apply_colors.sh
```
This will update `src/index.css` with the provided hex values. (Requires `jq` and a Unix-like shell.)

## Run locally
1. `npm install`
2. `npm run dev`
3. Open the Vite URL (usually http://localhost:5173)

## Git & GitHub
To prepare the repo locally:
```
git init
git add .
git commit -m "Initial: packaging-app-react v2"
```
To push to a GitHub repo named `packaging-app-react`:
1. Create an empty repository on GitHub named `packaging-app-react`.
2. Add remote and push:
```
git remote add origin https://github.com/<your-username>/packaging-app-react.git
git branch -M main
git push -u origin main
```
If you want me to push it for you, provide a temporary GitHub personal access token (PAT) with `repo` permissions and the target GitHub username. I can then push the repo on your behalf.

## Note about color sampling
I attempted to fetch exact colors from the live site but couldn't access `https://packaging-app.vercel.app` from this environment. That's why this version provides `colors.json` for you to paste exact hex values. If you paste the exact hex values here I will apply them and repackage, or I can try fetching again if you prefer.
