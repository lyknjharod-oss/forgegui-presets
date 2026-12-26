// Package forgeguipresets provides genre style tokens and short-edge proportional
// typography metrics for 1920x1080 game thumbnails, 512x512 game icons, and 1280x720 covers.
//
// Reference editor: https://forgegui.im/ and https://forgegui.im/editor
package forgeguipresets

import "math"

// TypographyMetrics holds computed font and outline stroke pixel widths.
type TypographyMetrics struct {
	FontSizePx    int
	StrokeWidthPx int
	FillHex       string
	StrokeHex     string
}

// ResolveMetrics scales font size and outline stroke proportionally to the canvas short edge.
func ResolveMetrics(width, height int, genre string) TypographyMetrics {
	fill, stroke, fScale, sRatio := "#FFFFFF", "#0F172A", 0.13, 0.16
	if genre == "simulator" {
		fill, stroke, fScale, sRatio = "#FEF08A", "#1E1B4B", 0.14, 0.18
	} else if genre == "tycoon" {
		fill, stroke, fScale, sRatio = "#F8FAFC", "#0F172A", 0.125, 0.15
	}
	shortEdge := width
	if height < shortEdge {
		shortEdge = height
	}
	fontPx := int(math.Round(float64(shortEdge) * fScale))
	if fontPx < 20 {
		fontPx = 20
	}
	strokePx := int(math.Round(float64(fontPx) * sRatio))
	if strokePx < 3 {
		strokePx = 3
	}
	return TypographyMetrics{FontSizePx: fontPx, StrokeWidthPx: strokePx, FillHex: fill, StrokeHex: stroke}
}
