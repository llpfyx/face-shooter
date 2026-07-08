@echo off
rem ============================================
rem  KaoBlast ワンクリックデプロイ
rem  使い方:
rem   1. このファイルをリポジトリのフォルダ
rem      (例: C:\Users\User\face-shooter)に置く
rem   2. Claudeから index.html をダウンロード
rem      (ダウンロードフォルダに保存される)
rem   3. このファイルをダブルクリック
rem ============================================
cd /d %~dp0

echo [1/4] Downloads の index.html を取り込みます...
if not exist "%USERPROFILE%\Downloads\index.html" (
  echo エラー: Downloads に index.html がありません。
  echo Claudeからファイルをダウンロードしてから再実行してください。
  pause
  exit /b 1
)
copy /Y "%USERPROFILE%\Downloads\index.html" index.html >nul
del "%USERPROFILE%\Downloads\index.html"

echo [2/4] 変更を記録します...
git add -A
git commit -m "update: %date% %time%"

echo [3/4] GitHub へ送信します...
git push
if errorlevel 1 (
  echo エラー: push に失敗しました。ネット接続かGitHubログインを確認してください。
  pause
  exit /b 1
)

echo [4/4] 完了! 1〜2分後に反映されます。
echo スマホでは末尾に ?v=適当な数字 を付けて開くと確実です。
pause
