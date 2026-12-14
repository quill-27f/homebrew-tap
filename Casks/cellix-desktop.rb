cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.37.0"
  sha256 arm:   "6fa6c6ec08604bfa664dfde5250516e92d7e007ac91ff1441d77979063d889ed",
         intel: "eefdf04d93c5336e1da490109477857c5cdf7c6b8216972abab2be2b81d8811f"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
