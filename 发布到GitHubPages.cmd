@echo off
git remote get-url origin >nul 2>nul
if errorlevel 1 (
  echo 还没有设置 GitHub 仓库。请先运行：设置GitHub仓库.cmd
  pause
  exit /b 1
)
git add calendar.ics index.html README.md README.txt .nojekyll
git diff --cached --quiet
if not errorlevel 1 (
  echo 没有新的日历变化需要发布。
  pause
  exit /b 0
)
git commit -m "Update work manager calendar"
git push -u origin main
echo.
echo 发布完成。请在 GitHub Pages 中确认页面已启用。
pause
