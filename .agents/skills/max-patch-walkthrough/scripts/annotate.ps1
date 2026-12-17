param(
    [Parameter(Mandatory)][string]$Source,
    [Parameter(Mandatory)][string]$Layout,
    [Parameter(Mandatory)][string]$Output
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$sourcePath = (Resolve-Path -LiteralPath $Source).Path
$outputPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Output)
if ($sourcePath -eq $outputPath) { throw 'Use a separate output file.' }

$spec = Get-Content -Raw -LiteralPath $Layout | ConvertFrom-Json
$inputImage = [Drawing.Bitmap]::new($sourcePath)
try {
    $bounds = [Drawing.Rectangle]::new(0, 0, $inputImage.Width, $inputImage.Height)
    $crop = $bounds
    if ($spec.crop) {
        $left, $top, $width, $height = $spec.crop
        $crop = [Drawing.Rectangle]::new($left, $top, $width, $height)
        if ($crop.Width -le 0 -or $crop.Height -le 0 -or !$bounds.Contains($crop)) {
            throw 'Crop must fit inside the source image.'
        }
    }

    $image = $inputImage.Clone($crop, [Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $canvas = [Drawing.Graphics]::FromImage($image)
    $edge = [Drawing.Pen]::new([Drawing.Color]::FromArgb(195, 153, 66), 2)
    $head = [Drawing.Drawing2D.AdjustableArrowCap]::new(5, 6)
    $titleFont = [Drawing.Font]::new('Segoe UI', 13, [Drawing.FontStyle]::Bold, [Drawing.GraphicsUnit]::Pixel)
    $bodyFont = [Drawing.Font]::new('Segoe UI', 13, [Drawing.FontStyle]::Regular, [Drawing.GraphicsUnit]::Pixel)
    $background = [Drawing.SolidBrush]::new([Drawing.Color]::FromArgb(34, 33, 31))
    $accentBrush = [Drawing.SolidBrush]::new($edge.Color)
    try {
        $canvas.SmoothingMode = [Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $canvas.TextRenderingHint = [Drawing.Text.TextRenderingHint]::AntiAliasGridFit
        $canvas.TranslateTransform(-$crop.X, -$crop.Y)
        foreach ($callout in $spec.callouts) {
            $left, $top, $width, $height = $callout.box
            $box = [Drawing.Rectangle]::new($left, $top, $width, $height)
            $x, $y = $callout.target
            if (!$crop.Contains($box) -or !$crop.Contains([int]$x, [int]$y) -or $box.Contains([int]$x, [int]$y)) {
                throw "Callout and target must fit inside the crop without overlapping: $($callout.title)"
            }
            $anchorX = [Math]::Clamp([int]$x, $box.Left, $box.Right)
            $anchorY = [Math]::Clamp([int]$y, $box.Top, $box.Bottom)
            $edge.CustomEndCap = $head
            $canvas.DrawLine($edge, [int]$anchorX, [int]$anchorY, [int]$x, [int]$y)
        }
        $edge.EndCap = [Drawing.Drawing2D.LineCap]::Flat
        foreach ($callout in $spec.callouts) {
            $left, $top, $width, $height = $callout.box
            $box = [Drawing.Rectangle]::new($left, $top, $width, $height)
            $canvas.FillRectangle($background, $box)
            $canvas.DrawRectangle($edge, $box)
            $title = [Drawing.RectangleF]::new($box.X + 11, $box.Y + 7, $box.Width - 22, 18)
            $body = [Drawing.RectangleF]::new($box.X + 11, $box.Y + 28, $box.Width - 22, $box.Height - 32)
            $canvas.DrawString($callout.title, $titleFont, $accentBrush, $title)
            $canvas.DrawString($callout.body, $bodyFont, [Drawing.Brushes]::White, $body)
        }
        $image.Save($outputPath, [Drawing.Imaging.ImageFormat]::Png)
    } finally {
        $accentBrush.Dispose()
        $background.Dispose()
        $bodyFont.Dispose()
        $titleFont.Dispose()
        $head.Dispose()
        $edge.Dispose()
        $canvas.Dispose()
        $image.Dispose()
    }
} finally {
    $inputImage.Dispose()
}
