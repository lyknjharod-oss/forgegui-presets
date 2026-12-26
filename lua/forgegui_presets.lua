local M = {}

M.GENRES = {
  obby = { fill = "#FFE600", stroke = "#111827", font_scale = 0.135, stroke_ratio = 0.16 },
  simulator = { fill = "#FFFFFF", stroke = "#0F172A", font_scale = 0.140, stroke_ratio = 0.18 },
  tycoon = { fill = "#38BDF8", stroke = "#082F49", font_scale = 0.125, stroke_ratio = 0.15 },
  horror = { fill = "#F8FAFC", stroke = "#450A0A", font_scale = 0.115, stroke_ratio = 0.14 },
}

function M.resolve_typography(width, height, genre)
  local g = M.GENRES[genre] or M.GENRES.simulator
  local short_edge = math.min(width, height)
  local font_px = math.floor(short_edge * g.font_scale + 0.5)
  local stroke_px = math.max(2, math.floor(font_px * g.stroke_ratio + 0.5))
  return { fill = g.fill, stroke = g.stroke, font_size_px = font_px, stroke_width_px = stroke_px }
end

return M
