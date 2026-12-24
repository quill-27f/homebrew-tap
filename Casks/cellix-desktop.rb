cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.40.1"
  sha256 arm:   "471bf573261b2c96348bfa8783b9e0d07322eaf90e036fd645894a30d171df00",
         intel: "5f77d21aa2a74724fed16b288b69966fa88b2fa9f4824bbc5d5e7a87d84cb65b"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
