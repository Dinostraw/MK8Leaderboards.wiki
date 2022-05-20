# Delete prior revisions from a GitHub wiki so that only the most-recent
# version of the content is available.

# Clone the wiki.
git clone https://github.com/Dinostraw/MK8Leaderboards.wiki.git
git config user.email 105689004+Dinostraw@users.noreply.github.com
git config user.name Dinostraw

# Remove the .git folder.
rm -rf .git

# Reconstruct the local repo with only latest content
git init
git add .
git commit -m "Initial commit"

# Push to GitHub
gh auth login
git remote add origin https://github.com/Dinostraw/MK8Leaderboards.wiki.git
git push -u --force origin master
