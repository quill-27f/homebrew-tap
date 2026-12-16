cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.38.3"
  sha256 arm:   "6014a76894f6e92e29a2ee878de3ab6ccfb101a9ad36d86f0c5570b4c5ba056b",
         intel: "7ca4a8e5c49fdec1d5cf60e087399477e4d2778323c88089da86ee3a78fd27fe"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
