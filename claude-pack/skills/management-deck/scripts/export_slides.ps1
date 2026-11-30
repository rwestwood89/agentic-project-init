param([string]$src, [string]$out, [int]$width = 1333, [int]$height = 750)
# Export every slide of a deck to PNG with PowerPoint itself (s1.png ... sN.png). Paths are Windows paths.
$app = New-Object -ComObject PowerPoint.Application
$pres = $app.Presentations.Open($src, $true, $false, $false)
$n = $pres.Slides.Count
for ($i = 1; $i -le $n; $i++) { $pres.Slides.Item($i).Export("$out\s$i.png", "PNG", $width, $height) }
$pres.Close()
Write-Output "exported $n"
