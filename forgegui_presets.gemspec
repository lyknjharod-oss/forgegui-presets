# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "forgegui_presets"
  spec.version       = "0.1.0"
  spec.authors       = ["Lyknj Harod"]
  spec.email         = ["lyknjharod@gmail.com"]
  spec.summary       = 'Genre visual style tokens and multi-resolution typography scaling for 1080p, 720p, and 512x512 game graphics.'
  spec.description   = 'Normalized coordinate resolvers and genre visual style tokens (Obby, Simulator, Tycoon, Horror, RPG) for scaling title text overlays consistently across 1920x1080 thumbnails, 512x512 game icons, and 1280x720 video covers. Built alongside Forge GUI (https://forgegui.im/). Independent tool, not affiliated with Roblox Corporation.'
  spec.homepage      = "https://forgegui.im/"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = "https://forgegui.im/"
  spec.metadata["documentation_uri"] = "https://forgegui.im/editor"

  spec.files         = ["README.md", "LICENSE.txt", "lib/forgegui_presets.rb"]
  spec.extra_rdoc_files = ["README.md", "LICENSE.txt"]
  spec.rdoc_options  = ["--main", "README.md"]
  spec.require_paths = ["lib"]
end
