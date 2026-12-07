# 로컬 HTML을 이 저장소의 index.html로 동기화 (바이트 단위 동일 복사)
# 사용법: pwsh -File sync.ps1
$ErrorActionPreference = 'Stop'
$src = Join-Path $PSScriptRoot '..\office_practice\ms365시뮬레이터.html'
$dst = Join-Path $PSScriptRoot 'index.html'
if (-not (Test-Path $src)) { Write-Error "로컬 파일을 찾을 수 없습니다: $src"; exit 1 }
Copy-Item -LiteralPath $src -Destination $dst -Force
$a = (Get-FileHash -LiteralPath $src -Algorithm SHA256).Hash
$b = (Get-FileHash -LiteralPath $dst -Algorithm SHA256).Hash
if ($a -eq $b) { Write-Host "동기화 완료: index.html == 로컬 (동일)" }
else { Write-Error "동기화 실패: 내용이 다릅니다" }
