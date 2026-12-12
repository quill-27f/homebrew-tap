cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.34.4"
  sha256 arm:   "26861f8b0eedb740d69ce4f4bc3b6d5139579787365ce71b7a647d5bb63a8d6d",
         intel: "eead45f1e0a3d597fa352c3ceb04dfa5119e2e132dca8f91914bbea95b20cf63"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
