cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.34.1"
  sha256 arm:   "ba146579972563f3db8b3b7177a40efdeba99998916c4a4efb8ba954cbedfdfd",
         intel: "c458009a8973b00e9d62d8c37dde3af58b7d6dcb884792fba77d901a94bc1121"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
