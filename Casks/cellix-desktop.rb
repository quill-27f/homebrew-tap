cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.41.8"
  sha256 arm:   "9f9838adbe8778b7ced7cdb33166fe1574f6acaafce224184550b9bad55a9567",
         intel: "3478691f285e925660537d5576910e7cf4bc7632cfc8a7d74091c6533f0f48c9"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
