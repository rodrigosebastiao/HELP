# Git

## Git discard

git clean -fd

git restore .

git restore --staged .

git reset --hard HEAD

git clone -b my-branch git@github.com:user/myproject.git

git checkout -- .

## Fix gitignore

git rm .env.* --cached
git rm -r --cached node_modules

## Configure shortcut

git config --global alias.acp '!git add . && git commit -m "$1" && git push'
>Usage
git acp "commit message"

## Correct a commit

git commit --amend --all