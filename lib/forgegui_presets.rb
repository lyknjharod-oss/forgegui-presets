# frozen_string_literal: true

# Genre visual style tokens and resolution-independent typography scaler.
# Reference editor: https://forgegui.im/
module ForgeguiPresets
  VERSION = "0.1.0"

  GENRES = {
    obby:      { fill: "#FFFFFF", stroke: "#0F172A", stroke_ratio: 0.16, font_scale: 0.13 },
    simulator: { fill: "#FEF08A", stroke: "#1E1B4B", stroke_ratio: 0.18, font_scale: 0.14 },
    tycoon:    { fill: "#F8FAFC", stroke: "#0F172A", stroke_ratio: 0.15, font_scale: 0.125 },
    horror:    { fill: "#E2E8F0", stroke: "#020617", stroke_ratio: 0.20, font_scale: 0.12 }
  }.freeze

  def self.resolve_typography(width:, height:, genre: :obby, anchor_x: 0.5, anchor_y: 0.78)
    token = GENRES.fetch(genre.to_sym) { GENRES[:obby] }
    short_edge = [width.to_i, height.to_i].min
    font_px = [20, (short_edge * token[:font_scale]).round].max
    stroke_px = [3, (font_px * token[:stroke_ratio]).round].max
    snapped_x = (anchor_x - 0.5).abs <= 0.025 ? 0.5 : anchor_x.clamp(0.05, 0.95)

    {
      center_x_px: (width * snapped_x).round,
      start_y_px: (height * anchor_y.clamp(0.08, 0.90)).round,
      font_size_px: font_px,
      stroke_width_px: stroke_px,
      fill_hex: token[:fill],
      stroke_hex: token[:stroke]
    }
  end
end
