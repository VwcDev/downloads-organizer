@echo off
setlocal

:: organize.cmd [folder] [--apply]
:: Sorts a messy folder (Downloads by default) into subfolders by
:: file type: Images, Videos, Audio, Documents, Archives, Installers,
:: Code, Other. Preview first, --apply to actually move.
:: Name clashes get " (2)", " (3)" ... nothing is overwritten.

set "DIR=%~1"
set "APPLY=0"
if /i "%~1"=="--apply" (set "DIR=" & set "APPLY=1")
if /i "%~2"=="--apply" set "APPLY=1"
if "%DIR%"=="" set "DIR=%USERPROFILE%\Downloads"
if not exist "%DIR%\" (
    echo folder not found: %DIR%
    exit /b 1
)

powershell -NoProfile -Command ^
  "$map = [ordered]@{" ^
  "  Images     = 'jpg jpeg png gif webp bmp svg heic ico tif tiff psd';" ^
  "  Videos     = 'mp4 mkv mov avi webm wmv flv m4v';" ^
  "  Audio      = 'mp3 wav flac aac ogg m4a opus wma';" ^
  "  Documents  = 'pdf doc docx xls xlsx ppt pptx txt md rtf odt csv epub';" ^
  "  Archives   = 'zip rar 7z tar gz bz2 xz iso';" ^
  "  Installers = 'exe msi msix appx';" ^
  "  Code       = 'js ts py lua json html css cs cpp c h java php sql xml yml yaml bat cmd ps1' };" ^
  "$lookup = @{}; foreach ($k in $map.Keys) { foreach ($e in $map[$k].Split(' ')) { $lookup[$e] = $k } };" ^
  "$files = Get-ChildItem -LiteralPath $env:DIR -File | Where-Object { $_.Name -ne 'desktop.ini' -and $_.Extension -notin '.crdownload','.part','.tmp' };" ^
  "if (-not $files) { '  nothing to organize'; exit 0 }" ^
  "$stats = @{};" ^
  "foreach ($f in $files) {" ^
  "  $cat = $lookup[$f.Extension.TrimStart('.').ToLower()]; if (-not $cat) { $cat = 'Other' };" ^
  "  $stats[$cat]++;" ^
  "  if ($env:APPLY -eq '1') {" ^
  "    $d = Join-Path $env:DIR $cat; New-Item -ItemType Directory -Force $d | Out-Null;" ^
  "    $t = Join-Path $d $f.Name; $n = 1;" ^
  "    while (Test-Path -LiteralPath $t) { $n++; $t = Join-Path $d ('{0} ({1}){2}' -f $f.BaseName, $n, $f.Extension) }" ^
  "    Move-Item -LiteralPath $f.FullName $t" ^
  "  } else { '  {0,-11} {1}' -f $cat, $f.Name } };" ^
  "''; $stats.GetEnumerator() | Sort-Object Name | ForEach-Object { '  {0,-11} {1}' -f $_.Name, $_.Value };" ^
  "''; if ($env:APPLY -eq '1') { '  moved {0} files' -f $files.Count } else { '  {0} files would be moved - run again with --apply' -f $files.Count }"
exit /b 0
