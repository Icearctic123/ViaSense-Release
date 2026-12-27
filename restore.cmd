@echo off
setlocal
pushd "%~dp0" || exit /b 1
powershell.exe -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $dest=Join-Path (Get-Location) 'ViaSense.zip'; $tmp=$dest+'.partial'; if(Test-Path -LiteralPath $dest){throw 'ViaSense.zip already exists.'}; $out=[IO.File]::Open($tmp,'CreateNew','Write'); try { foreach($n in 1..22){$file=Join-Path (Get-Location) ('parts/ViaSense.zip.{0:D3}' -f $n); $src=[IO.File]::OpenRead($file); try{$src.CopyTo($out)}finally{$src.Dispose()}} }finally{$out.Dispose()}; $alg=[Security.Cryptography.SHA256]::Create(); $f=[IO.File]::OpenRead($tmp); try{$hash=[BitConverter]::ToString($alg.ComputeHash($f)).Replace('-','')}finally{$f.Dispose();$alg.Dispose()}; if($hash -ne '767561a5ee766d63415488c7d0d5164010eb76304b81be178c17a4fa1989b193'){throw 'SHA-256 mismatch.'}; [IO.File]::Move($tmp,$dest); Write-Host 'Verified ViaSense.zip'"
set "result=%errorlevel%"
popd
if not "%result%"=="0" echo Restore failed. Check the files and try again in a fresh folder.
if /i not "%~1"=="--quiet" pause
exit /b %result%
