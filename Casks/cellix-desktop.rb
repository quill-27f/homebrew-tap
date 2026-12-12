cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.34.6"
  sha256 arm:   "33e59637b8af3a80d3fce01dc18307079992b5dc6e9d932365e3465a93c0ce07",
         intel: "bc59130cc39a2628e931070ca0abfe8e4f3377bd74dd22e438dd4c93e9197b37"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
