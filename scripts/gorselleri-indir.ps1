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

# Hay Hay Turizm galerisi (Instagram). Bu adresler süreli; birkaç gün içinde çalıştırın.
$galeri = Join-Path $hedef "galeri"
New-Item -ItemType Directory -Force -Path $galeri | Out-Null
$instagram = [ordered]@{
  "hay-hay-turizm-01.jpg" = "https://instagram.fadb5-1.fna.fbcdn.net/v/t51.82787-15/937026264_18455199349134857_1924441718117538949_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=103&_nc_map=urlgen_bucketless&ig_cache_key=NDAzOTgyMzU2OTcyNTA4OTY5Mg%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkNBUk9VU0VMX0lURU0ueHBpZHIuNDA5Ni5zZHIucmVndWxhcl9waG90by5DMy4hQWJDUXZrcnM5Z0cifQ%3D%3D&_nc_ohc=wqsY8-GpxtQQ7kNvwErH-xw&_nc_oc=AdqPl4tIXGNt4O-y19l_18jFhoDnNuQb0bA7-7M83Nm1_TGSrSHPy0RXDoj5lumdf36YuFEi5tD0G-nWXWYkAd0E&_nc_zt=23&_nc_ht=instagram.fadb5-1.fna&_nc_gid=j7ylzIzLvqdsqKvfO3UlvQ&_nc_ss=79789&_nc_ct=FQQlFBUKLDwVCBUCJQQAAAA&oh=00_AQWqo3vHhBJJN9wyuvgM1JMnKqOgHZbGYLLtdiUbjmIKcQ&oe=6B2E171D"
  "hay-hay-turizm-02.jpg" = "https://instagram.fadb5-1.fna.fbcdn.net/v/t51.82787-15/933738730_18455199340134857_563924446558220140_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=108&_nc_map=urlgen_bucketless&ig_cache_key=NDAzOTgyMzU3Mzg2ODkyODM3MQ%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkNBUk9VU0VMX0lURU0ueHBpZHIuNDA5Ni5zZHIucmVndWxhcl9waG90by5DMy4hQWJDUXZrcnM5Z0cifQ%3D%3D&_nc_ohc=DUU4m036OFIQ7kNvwHdR2wu&_nc_oc=AdotsdtcB0N8wi5sIp0TTyZUaj8DIqE4QGpBZSOQxQd3o6Vw85FAr09CG2sDeTdRBPaUHufm0nyvzpqTRLOUDivG&_nc_zt=23&_nc_ht=instagram.fadb5-1.fna&_nc_gid=j7ylzIzLvqdsqKvfO3UlvQ&_nc_ss=79789&_nc_ct=FQQlFBUKLDwVCBUCJQQAAAA&oh=00_AQXzLZsCJOzzl7TN-sgbo1JB1uOYwXhhqJB4fpy8p8q7FQ&oe=6B2DE653"
  "hay-hay-turizm-03.jpg" = "https://instagram.fadb5-1.fna.fbcdn.net/v/t51.82787-15/932416148_18455199445134857_3988107677964930353_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=105&_nc_map=urlgen_bucketless&ig_cache_key=NDAzOTgyMzU3ODM5MDUyMDQ1OQ%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkNBUk9VU0VMX0lURU0ueHBpZHIuNDA5Ni5zZHIucmVndWxhcl9waG90by5DMy4hQWJDUXZrcnM5Z0cifQ%3D%3D&_nc_ohc=_ErXkK4nIiIQ7kNvwFr2Zzo&_nc_oc=AdrwGQozjM_6KM4HgEv3H3ZdyvA_EXzPijNSvXwAQWWBV6EgynYWgmTP52YBgUnnN8XB3CKr56uuGRV06Psu_om7&_nc_zt=23&_nc_ht=instagram.fadb5-1.fna&_nc_gid=j7ylzIzLvqdsqKvfO3UlvQ&_nc_ss=79789&_nc_ct=FQQlFBUKLDwVCBUCJQQAAAA&oh=00_AQWZSywyx-0g6RBmn141kXZqBudtinCenqJpxtfNXtdikw&oe=6B2E061E"
  "hay-hay-turizm-04.jpg" = "https://instagram.fadb5-1.fna.fbcdn.net/v/t51.82787-15/934176684_18455199574134857_5415496288203356435_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=102&_nc_map=urlgen_bucketless&ig_cache_key=NDAzOTgyMzU4MDAzNDcwODE5NA%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkNBUk9VU0VMX0lURU0ueHBpZHIuNDA5Ni5zZHIucmVndWxhcl9waG90by5DMy4hQWJDUXZrcnM5Z0cifQ%3D%3D&_nc_ohc=r8v_yV04wYQQ7kNvwGMtWMR&_nc_oc=AdoFFW8Za5D1IlbV7yDvNVBM9cIHc4aHqyKqN383fkHanEyUgvdnRVQECmE0tQoVCGT2-o1N7BzSVVFaPWlQdhX3&_nc_zt=23&_nc_ht=instagram.fadb5-1.fna&_nc_gid=j7ylzIzLvqdsqKvfO3UlvQ&_nc_ss=79789&_nc_ct=FQQlFBUKLDwVCBUCJQQAAAA&oh=00_AQVSs4Xep3JYbGX3SZu0aQxCWf_BCRezBSK1uL_VcdX-VQ&oe=6B2E1042"
  "hay-hay-turizm-05.jpg" = "https://instagram.fadb5-1.fna.fbcdn.net/v/t51.82787-15/935655305_18455199541134857_3174749208669104407_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=107&_nc_map=urlgen_bucketless&ig_cache_key=NDAzOTgyMzU4NDI4NzY0OTgzNg%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkNBUk9VU0VMX0lURU0ueHBpZHIuNDA5Ni5zZHIucmVndWxhcl9waG90by5DMy4hQWJDUXZrcnM5Z0cifQ%3D%3D&_nc_ohc=0etDSQx0s2YQ7kNvwG7zEQE&_nc_oc=Adqs-E2k5QOdidB4BCaa9IkSspFcV84UwhI1qNu3skHGfcu3PknJ8LKEDLuIWdz_Xne5zVknWrvUtsrcR3FfSawC&_nc_zt=23&_nc_ht=instagram.fadb5-1.fna&_nc_gid=j7ylzIzLvqdsqKvfO3UlvQ&_nc_ss=79789&_nc_ct=FQQlFBUKLDwVCBUCJQQAAAA&oh=00_AQXfKjNO6hrgaGHKsYCBJch3cxKCgbXRaIApZCyXAxIieA&oe=6B2E0FE5"
  "hay-hay-turizm-06.jpg" = "https://instagram.fadb5-1.fna.fbcdn.net/v/t51.82787-15/931605608_18455199430134857_7899730970400815300_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=108&_nc_map=urlgen_bucketless&ig_cache_key=NDAzOTgyMzU4NTg1NjMyOTI4MA%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkNBUk9VU0VMX0lURU0ueHBpZHIuNDA5Ni5zZHIucmVndWxhcl9waG90by5DMy4hQWJDUXZrcnM5Z0cifQ%3D%3D&_nc_ohc=6533XutdO_0Q7kNvwEXsXno&_nc_oc=AdqPAOFTVyZuRwH28Cgvt6gM6siHL7qzW15crA86U20KhVwUIfcUMJxLcnz3m0rHoDc4aT63xb4pR5SD9ZRMeYWN&_nc_zt=23&_nc_ht=instagram.fadb5-1.fna&_nc_gid=j7ylzIzLvqdsqKvfO3UlvQ&_nc_ss=79789&_nc_ct=FQQlFBUKLDwVCBUCJQQAAAA&oh=00_AQX31H3qqtKVVY7yCRjl0VZuM24ZVMQ8oghDhTxVHZwOaA&oe=6B2E0CDB"
  "hay-hay-turizm-07.jpg" = "https://instagram.fadb5-1.fna.fbcdn.net/v/t51.82787-15/932630456_18455199466134857_1928955885056089656_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=108&_nc_map=urlgen_bucketless&ig_cache_key=NDAzOTgyMzU4OTcxNTE5NDUwMw%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkNBUk9VU0VMX0lURU0ueHBpZHIuNDA5Ni5zZHIucmVndWxhcl9waG90by5DMy4hQWJDUXZrcnM5Z0cifQ%3D%3D&_nc_ohc=Buj-1Be5ZeQQ7kNvwERL0Ea&_nc_oc=AdrmKJxa8A7XSpGRKPYSE6obRlJynJsPQiv1BfbpFwna7ZNq5FcAxbd5DoR0DgafG9PKuZNFTeDWTg-UamBgWDnw&_nc_zt=23&_nc_ht=instagram.fadb5-1.fna&_nc_gid=j7ylzIzLvqdsqKvfO3UlvQ&_nc_ss=79789&_nc_ct=FQQlFBUKLDwVCBUCJQQAAAA&oh=00_AQVqw25UbWRH7FN55kpFYLplS8-bsmzbgohwPqnypQjPJQ&oe=6B2DF77C"
  "hay-hay-turizm-08.jpg" = "https://instagram.fadb5-1.fna.fbcdn.net/v/t51.82787-15/933911676_18455199526134857_7566250884965149322_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=107&_nc_map=urlgen_bucketless&ig_cache_key=NDAzOTgyMzU5MTQ2ODMzNzU0OQ%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkNBUk9VU0VMX0lURU0ueHBpZHIuNDA5Ni5zZHIucmVndWxhcl9waG90by5DMy4hQWJDUXZrcnM5Z0cifQ%3D%3D&_nc_ohc=N69WkmKSQOgQ7kNvwFA1DyS&_nc_oc=AdrJhaU0TcIJCZAePcAj3yjyKy1nOw86DNAOQGh5OeETxjBpribZmxnazPtvumF4sBEK40twIbe_bjrR_PJRbKMQ&_nc_zt=23&_nc_ht=instagram.fadb5-1.fna&_nc_gid=j7ylzIzLvqdsqKvfO3UlvQ&_nc_ss=79789&_nc_ct=FQQlFBUKLDwVCBUCJQQAAAA&oh=00_AQWJb7ZOjvqJXcynS8hkOqlxr0Hh9bmcp62n6vxdWyOKaA&oe=6B2DE9CA"
  "hay-hay-turizm-09.jpg" = "https://instagram.fadb5-1.fna.fbcdn.net/v/t51.82787-15/935026576_18455199517134857_2124113718762096499_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=104&_nc_map=urlgen_bucketless&ig_cache_key=NDAzOTgyMzYwMTM1ODQyNzgxNg%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkNBUk9VU0VMX0lURU0ueHBpZHIuNDA5Ni5zZHIucmVndWxhcl9waG90by5DMy4hQWJDUXZrcnM5Z0cifQ%3D%3D&_nc_ohc=3HC5sL8FNFYQ7kNvwHQLxHU&_nc_oc=AdoB25aGMK50bFaa8LF-6CQDaLUDNxsKW9wpFN5dBXc81KCbrfcn8WMfMn0xpR8jBNQ62-thzNKP0YlKxmsHRBZ6&_nc_zt=23&_nc_ht=instagram.fadb5-1.fna&_nc_gid=j7ylzIzLvqdsqKvfO3UlvQ&_nc_ss=79789&_nc_ct=FQQlFBUKLDwVCBUCJQQAAAA&oh=00_AQXzZtTAgGAKHbgKj7Pj4MxjivtZ6NXCYIOZLMj-6hK5Ng&oe=6B2E1284"
  "hay-hay-turizm-10.jpg" = "https://instagram.fadb5-1.fna.fbcdn.net/v/t51.82787-15/934767160_18455199631134857_7848802651381139847_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=110&_nc_map=urlgen_bucketless&ig_cache_key=NDAzOTgyMzYzNTIwNjUzNTcxMg%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkNBUk9VU0VMX0lURU0ueHBpZHIuNDA5NS5zZHIucmVndWxhcl9waG90by5DMy4hQWJDUXZrcnM5Z0cifQ%3D%3D&_nc_ohc=is2ZQYiJVTsQ7kNvwHCRVsd&_nc_oc=AdrBI12TohgmrOMXne5uN3ICeJVkw0PghrukbPiB07ss6Bj_kSqL2qd8vGCnHI8HEkyp1djr0f-XdsEJ2nwdoKDN&_nc_zt=23&_nc_ht=instagram.fadb5-1.fna&_nc_gid=j7ylzIzLvqdsqKvfO3UlvQ&_nc_ss=79789&_nc_ct=FQQlFBUKLDwVCBUCJQQAAAA&oh=00_AQWlW3XysSJ7RhKsicQ72cvnFijY9osnkWk8zX6Dah9MZQ&oe=6B2E15A7"
  "hay-hay-turizm-11.jpg" = "https://instagram.fadb5-1.fna.fbcdn.net/v/t51.82787-15/934713068_18455199646134857_6242482512053319897_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=104&_nc_map=urlgen_bucketless&ig_cache_key=NDAzOTgyMzYzOTk4ODAzNjI5OA%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkNBUk9VU0VMX0lURU0ueHBpZHIuNDA5Ni5zZHIucmVndWxhcl9waG90by5DMy4hQWJDUXZrcnM5Z0cifQ%3D%3D&_nc_ohc=BECRZrUAjAIQ7kNvwEtzZXM&_nc_oc=AdqKQL0UjdO_V38yCfXURVkG9mJgWN9mMLVryZVvFLQNFqAFOM6UBKit5OL3o4nWqcSqVAfzbzcHSeScEgU-qcfn&_nc_zt=23&_nc_ht=instagram.fadb5-1.fna&_nc_gid=j7ylzIzLvqdsqKvfO3UlvQ&_nc_ss=79789&_nc_ct=FQQlFBUKLDwVCBUCJQQAAAA&oh=00_AQWMJ7BtlsgNh0A53UekOdUNmKzhaAdaHvcy-7EslkWOCw&oe=6B2DE74E"
}
foreach ($ad in $instagram.Keys) {
  $dosya = Join-Path $galeri $ad
  Write-Host "İndiriliyor: galeri/$ad"
  try { Invoke-WebRequest -Uri $instagram[$ad] -OutFile $dosya -UseBasicParsing }
  catch { Write-Warning "$ad indirilemedi (bağlantının süresi dolmuş olabilir)." }
}

Write-Host "Tamamlandı. Görseller: $hedef"
