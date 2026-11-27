# makefun-news-image-20261126

[![make.fun](https://make.fun/badge/news-image-20261126.svg)](https://make.fun/bounty/news-image-20261126)
[![rank](https://make.fun/badge/news-image-20261126/tonive/makefun-news-image-20261126/rank.svg)](https://make.fun/bounty/news-image-20261126)
[![reward](https://make.fun/badge/news-image-20261126/tonive/makefun-news-image-20261126/reward.svg)](https://make.fun/bounty/news-image-20261126)


An illustrated front page for Thursday, November 26, 2026, covering U.S. tariff proposals, EU talks on Ukraine financing, Gaza, Thanksgiving travel disruptions, and Guinea-Bissau's election delay.

## Run the entry

From the repository root with Node.js 22, in PowerShell:

```powershell
$env:MAKEFUN_OUTPUT_DIR = 'out'
node main.ts
```

The program copies the checked-in image to `out/entry.png`. It creates the output directory if needed. No package installation is needed.

## Reproduce the artwork

Run the following on Windows with PowerShell 5.1 and the system Georgia and Segoe UI fonts:

```powershell
powershell.exe -NoProfile -File .\render-art.ps1
```

This regenerates `news.png` in the repository root using System.Drawing.

## Reporting sources

- Tariff proposals ([Associated Press](https://apnews.com/article/b94a693004ad8f9b5e78f7aafb196a71))
- Brussels talks ([European Council](https://www.consilium.europa.eu/media/ysfdpeob/president-costa-s-invitation-letter-to-the-extraordinary-european-council-26-27-november.pdf), [Agence Europe](https://agenceurope.eu/en/bulletin/article/13990/4/eu27-to-discuss-eu-financial-support-for-ukraine-in-2027-and-beyond))
- Gaza ([Associated Press](https://apnews.com/article/gaza-iran-israel-uae-hormuz-november-26-2026-522676f17532b878878ff7a4347d0e31))
- Thanksgiving travel ([Associated Press](https://apnews.com/article/thanksgiving-weather-storm-macys-king-tides-e8bc9bc454c933dacffe89b1139c4d3c))
- Guinea-Bissau elections ([Associated Press](https://apnews.com/article/bissau-elections-guineabissau-2d79de9288a79740c0bce093c004a14c))
