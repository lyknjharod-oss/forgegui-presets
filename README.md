# Forge GUI Genre Tokens & Typography Scaler (`forgegui_presets`)

Resolution-independent typography scaling and genre visual tokens (`Obby`, `Simulator`, `Tycoon`, `Horror`, and more) for `1920x1080` game thumbnails, `512x512` game icons, and `1280x720` covers, developed alongside [Forge GUI](https://forgegui.im/).

> **Disclaimer**: Independent creator tool, not affiliated with Roblox Corporation.

## Features

- Typed color, outline, and stroke-ratio tokens across common Roblox game genres
- Short-edge proportional font and outline stroke calculation across `1920x1080`, `1280x720`, and `512x512`
- Normalized anchor (`0.0–1.0`) coordinate resolution with magnetic horizontal center snapping

## Quick Usage (Ruby)

```ruby
require "forgegui_presets"

metrics = ForgeguiPresets.resolve_typography(width: 512, height: 512, genre: :simulator)
puts metrics[:font_size_px]   # => 72
puts metrics[:stroke_width_px] # => 13
```

## Online Generator & Title Editor References

- **Forge GUI Online Generator**: [https://forgegui.im/](https://forgegui.im/)
- **Free In-Browser Title Text Editor**: [https://forgegui.im/editor](https://forgegui.im/editor)
- **Roblox Game Icon Maker (`512x512`)**: [https://forgegui.im/roblox-game-icon-maker](https://forgegui.im/roblox-game-icon-maker)
- **Roblox Thumbnail Size Reference**: [https://forgegui.im/roblox-thumbnail-size](https://forgegui.im/roblox-thumbnail-size)
- **How to Make a Roblox Thumbnail Guide**: [https://forgegui.im/how-to-make-a-roblox-thumbnail](https://forgegui.im/how-to-make-a-roblox-thumbnail)

## License

MIT License.
