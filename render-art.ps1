# Run with Windows PowerShell 5.1.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$bitmap = [Drawing.Bitmap]::new(1024, 1024, [Drawing.Imaging.PixelFormat]::Format24bppRgb)
$canvas = [Drawing.Graphics]::FromImage($bitmap)
$canvas.SmoothingMode = 'AntiAlias'
$canvas.TextRenderingHint = 'AntiAliasGridFit'
$ink = '#192831'
$muted = '#43545B'
$red = '#9D342C'
$paper = '#F6EFE2'

function Color($hex) { [Drawing.ColorTranslator]::FromHtml($hex) }
function Rect($x, $y, $w, $h, $hex) {
    $brush = [Drawing.SolidBrush]::new((Color $hex))
    try { $canvas.FillRectangle($brush, $x, $y, $w, $h) } finally { $brush.Dispose() }
}
function Line($x1, $y1, $x2, $y2, $hex, $width = 2) {
    $pen = [Drawing.Pen]::new((Color $hex), $width)
    try { $canvas.DrawLine($pen, $x1, $y1, $x2, $y2) } finally { $pen.Dispose() }
}
function Disc($x, $y, $diameter, $hex) {
    $brush = [Drawing.SolidBrush]::new((Color $hex))
    try { $canvas.FillEllipse($brush, $x, $y, $diameter, $diameter) } finally { $brush.Dispose() }
}
function Label($s, $x, $y, $size, $hex = $ink, $face = 'Segoe UI', $style = 'Bold') {
    $font = [Drawing.Font]::new($face, $size, [Drawing.FontStyle]$style, 'Pixel')
    $brush = [Drawing.SolidBrush]::new((Color $hex))
    try {
        $canvas.DrawString($s, $font, $brush, [single]$x, [single]$y, [Drawing.StringFormat]::GenericTypographic)
    } finally { $brush.Dispose(); $font.Dispose() }
}
function Container($x, $y, $w, $hex) {
    Rect $x $y $w 49 $hex
    for ($rib = $x + 9; $rib -lt $x + $w - 5; $rib += 10) {
        Line $rib ($y + 6) $rib ($y + 43) $ink 2
    }
    Line $x ($y + 48) ($x + $w) ($y + 48) $ink 3
}

try {
    $canvas.Clear((Color $paper))
    Rect 32 28 960 7 $ink
    Label 'WORLD NEWS' 32 49 74 $ink 'Georgia'
    Label 'THURSDAY' 718 56 21 $red
    Label 'NOV 26, 2026' 718 83 38 $ink 'Georgia'
    Rect 32 140 960 3 $ink

    # Trade lead. A customs document overlaps stacked shipping containers.
    Rect 32 161 960 267 '#EDE0CE'
    Rect 647 161 345 267 '#203D45'
    Disc 842 181 117 '#DDBD87'
    Line 660 369 984 369 '#789EA0' 2
    Container 669 316 122 '#BF684E'
    Container 793 316 102 '#D9A457'
    Container 701 265 125 '#79A8A2'
    Container 893 316 80 '#789EA0'
    Rect 837 219 119 86 '#102B33'
    Rect 828 209 119 86 $paper
    Label 'PROPOSED' 838 222 19 $red
    Line 838 254 932 254 '#A28E72'
    Line 838 266 923 266 '#A28E72'
    Line 838 278 894 278 '#A28E72'
    Label 'TRADE  /  AP' 51 179 20 $red
    Label 'China and Japan' 49 212 57 $ink 'Georgia'
    Label 'push back on' 49 267 57 $ink 'Georgia'
    Label 'U.S. tariff proposals' 49 323 55 $ink 'Georgia'

    # Brussels and Gaza share the second row.
    Rect 32 448 470 287 '#DFE9E6'
    Rect 522 448 470 287 '#E9DFD7'
    Label 'EUROPE  /  EU COUNCIL, AGENCE EUROPE' 48 460 17 '#285950'
    Label 'GAZA  /  AP' 538 460 18 $red
    Label 'EU opens talks on' 48 494 39 $ink 'Georgia'
    Label 'Ukraine financing' 48 534 39 $ink 'Georgia'
    Label '10 Palestinians' 538 494 39 $ink 'Georgia'
    Label 'killed in Gaza' 538 534 39 $ink 'Georgia'
    Label 'EUR 45B loan proposed' 48 592 29 '#285950'
    Label 'Brussels talks cover the EU' 48 637 25 $ink 'Segoe UI' 'Regular'
    Label 'budget and 2027 funding.' 48 668 25 $ink 'Segoe UI' 'Regular'
    Label 'Health officials cite Israeli' 538 595 25 $ink 'Segoe UI' 'Regular'
    Label 'strikes and a shooting.' 538 626 25 $ink 'Segoe UI' 'Regular'
    # Meeting table, seats and a paper agenda.
    Disc 412 655 74 '#2D6058'
    Rect 430 676 39 30 '#B7D0C8'
    Rect 438 681 20 15 $paper
    foreach ($seat in @(430, 450)) {
        Rect $seat 667 13 6 '#D7B674'
        Rect $seat 709 13 6 '#D7B674'
    }
    # A quiet skyline serves as a symbolic illustration.
    Disc 893 656 44 '#CFAD91'
    Rect 862 694 23 23 '#7B675E'
    Rect 887 683 27 34 '#7B675E'
    Rect 916 690 22 27 '#7B675E'
    Rect 940 676 29 41 '#7B675E'
    Line 853 718 975 718 '#7B675E'

    Rect 32 756 960 3 $ink
    Line 512 775 512 977 '#B7AA98'
    Label 'UNITED STATES  /  AP' 32 775 18 '#285950'
    Label 'GUINEA-BISSAU  /  AP' 532 775 18 $red
    Label 'Storms disrupt' 32 805 39 $ink 'Georgia'
    Label 'Thanksgiving travel' 32 846 39 $ink 'Georgia'
    Label 'Elections delayed' 532 805 39 $ink 'Georgia'
    Label 'to November 2028' 532 846 39 $ink 'Georgia'
    Label 'Rain, wind and flooding' 32 913 23 $ink 'Segoe UI' 'Regular'
    Label 'hit parts of the U.S.' 32 942 23 $ink 'Segoe UI' 'Regular'
    Label 'Military authorities put off' 532 913 23 $ink 'Segoe UI' 'Regular'
    Label 'presidential and legislative votes.' 532 942 23 $ink 'Segoe UI' 'Regular'
    # Rain over a road, and a ballot entering a box.
    foreach ($drop in @(413, 428, 443, 458, 473)) {
        Line $drop 911 ($drop - 10) 932 '#3C797B' 3
    }
    Line 421 941 408 970 $ink 3
    Line 450 941 465 970 $ink 3
    Line 436 944 436 951 '#3C797B' 3
    Line 436 957 436 967 '#3C797B' 3
    Rect 917 938 63 34 '#9D342C'
    Line 928 938 969 938 $ink 3
    Rect 938 908 24 29 '#D8BA8A'
    Line 943 920 948 925 $ink 2
    Line 948 925 957 915 $ink 2
    Rect 32 991 960 5 $ink
    $bitmap.Save((Join-Path $PSScriptRoot 'news.png'), [Drawing.Imaging.ImageFormat]::Png)
} finally {
    $canvas.Dispose()
    $bitmap.Dispose()
}
