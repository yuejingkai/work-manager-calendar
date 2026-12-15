@echo off
set /p REMOTE_URL=请输入 GitHub 仓库地址，例如 https://github.com/用户名/work-manager-calendar.git ：
if "%REMOTE_URL%"=="" (
  echo 没有输入仓库地址，已取消。
  pause
  exit /b 1
)
git init
git branch -M main
git config user.name "Work Manager Calendar"
git config user.email "calendar@work-manager.local"
git remote remove origin 2>nul
git remote add origin "%REMOTE_URL%"
echo 已设置远程仓库：
git remote -v
pause

