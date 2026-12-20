# Sitede kullanılan fotoğrafları Aliağa Belediyesi haber arşivinden indirip
# assets/img klasörüne kaydeder. Proje klasöründe PowerShell ile çalıştırın:
#   powershell -ExecutionPolicy Bypass -File .\scripts\gorselleri-indir.ps1
$ErrorActionPreference = "Stop"
$hedef = Join-Path $PSScriptRoot "..\assets\img"
New-Item -ItemType Directory -Force -Path $hedef | Out-Null

$kaynak = "https://www.aliaga.bel.tr/assets/upload/haberler"
$gorseller = [ordered]@{
  "evrim-atolye.jpg"       = "$kaynak/2-aliaganin-yildiz-cocuklari-tiyatro-ile-parliyor.jpg"
  "atolye-1.jpg"           = "$kaynak/1-aliaganin-yildiz-cocuklari-tiyatro-ile-parliyor.jpg"
  "atolye-3.jpg"           = "$kaynak/3-aliaganin-yildiz-cocuklari-tiyatro-ile-parliyor.jpg"
  "atolye-4.jpg"           = "$kaynak/4-aliaganin-yildiz-cocuklari-tiyatro-ile-parliyor.jpg"
  "atolye-5.jpg"           = "$kaynak/5-aliaganin-yildiz-cocuklari-tiyatro-ile-parliyor.jpg"
  "hanegiller-selam.jpg"   = "$kaynak/7-aliagada-ucuncu-hafta-tiyatro-ve-muzikle-renklendi.jpg"
  "hanegiller-kadro.jpg"   = "$kaynak/6-aliagada-ucuncu-hafta-tiyatro-ve-muzikle-renklendi.jpg"
  "seyirci-acikhava.jpg"   = "$kaynak/4-aliagada-ucuncu-hafta-tiyatro-ve-muzikle-renklendijpg.jpeg"
}

foreach ($ad in $gorseller.Keys) {
  $dosya = Join-Path $hedef $ad
  Write-Host "İndiriliyor: $ad"
  Invoke-WebRequest -Uri $gorseller[$ad] -OutFile $dosya -UseBasicParsing
}
Write-Host "Tamamlandı. Görseller: $hedef"
