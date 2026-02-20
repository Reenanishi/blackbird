# REPO_URL https://github.com/Reenanishi/blackbird

# Step 1: Create React app
npx create-react-app . --yes

# Step 2: Commit the code, create GitHub repo (remote + push)
git remote add origin https://github.com/Reenanishi/blackbird.git
git branch -M main
git push -u origin main
# Or with GitHub CLI: gh repo create blackbird --public --source=. --remote=origin --push

# Step 3: Switch branch to "update_logo"
git checkout -b update_logo

# Step 4 & 5: Replace logo/link in src/App.js, then commit and push
git add src/App.js
git commit -m "Update logo and link to Propeller Aero"
git push -u origin update_logo

# Step 6: Create PR from "update_logo" to "main" using GitHub CLI
gh pr create --base main --head update_logo --title "Update logo and link" --body "Replace logo with Propeller Aero vector and link to dirtmate."

# Step 7: Merge the PR using GitHub CLI
gh pr merge --merge
