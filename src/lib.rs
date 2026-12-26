//! Genre visual style tokens and multi-resolution typography scaling across
//! `1920x1080` game thumbnails, `512x512` game icons, and `1280x720` covers.
//!
//! Reference tools: [Forge GUI](https://forgegui.im/) ·
//! [Online Title Text Editor](https://forgegui.im/editor) ·
//! [Roblox Game Icon Maker](https://forgegui.im/roblox-game-icon-maker) ·
//! [Roblox Thumbnail Size Reference](https://forgegui.im/roblox-thumbnail-size).
//!
//! *Independent creator tool, not affiliated with Roblox Corporation.*

/// Computed pixel metrics for a title overlay at a target resolution.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct TypographyMetrics {
    pub font_size_px: u32,
    pub stroke_width_px: u32,
}

/// Scales font size and outline stroke width proportionally to the shorter canvas edge.
pub fn resolve_typography_metrics(width: u32, height: u32, font_scale: f64, stroke_ratio: f64) -> TypographyMetrics {
    let short_edge = width.min(height) as f64;
    let font_size_px = ((short_edge * font_scale).round() as u32).max(20);
    let stroke_width_px = ((font_size_px as f64 * stroke_ratio).round() as u32).max(3);
    TypographyMetrics {
        font_size_px,
        stroke_width_px,
    }
}
