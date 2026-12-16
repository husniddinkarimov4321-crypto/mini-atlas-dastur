# Mini Atlas — bir qatorli o'rnatish (Windows ogohlantirishisiz).
# Ishlatish: Win+R → quyidagini yozing → Enter:
#   powershell -ep bypass -c "irm https://raw.githubusercontent.com/husniddinkarimov4321-crypto/mini-atlas-dastur/main/ornat.ps1 | iex"
# Nima qiladi: latest.json dan oxirgi versiyani oladi, o'rnatgichni yuklab sha256 ni tekshiradi
# va o'rnatadi (faqat joriy foydalanuvchiga, admin huquqi kerak emas). Boshqa hech narsa qilmaydi.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$base = 'https://raw.githubusercontent.com/husniddinkarimov4321-crypto/mini-atlas-dastur/main'
Write-Host 'Mini Atlas: oxirgi versiya tekshirilmoqda...'
$m = Invoke-RestMethod "$base/latest.json"
$f = Join-Path $env:TEMP "MiniAtlas-setup-$($m.version).exe"
Write-Host "Yuklanmoqda: $($m.version) ..."
Invoke-WebRequest $m.url -OutFile $f -UseBasicParsing
$h = (Get-FileHash $f -Algorithm SHA256).Hash.ToLower()
if ($h -ne $m.sha256.ToLower()) { Remove-Item $f; throw "Fayl buzilgan (sha256 mos emas). Qayta urinib ko'ring." }
Write-Host "O'rnatilmoqda..."
$p = Start-Process $f -ArgumentList '/P','/R' -PassThru
$p.WaitForExit()  # faqat o'rnatgichni kutadi (-Wait qayta ochilgan dasturni ham kutib qolardi)
Remove-Item $f -ErrorAction SilentlyContinue
Write-Host "Tayyor! Ish stolida 'Mini Atlas' yorlig'i bor." -ForegroundColor Green
