cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.42.0"
  sha256 arm:   "3c452a4cb35a11b51aa46f42ed0e19ef9debbb326c1d35739614b9583c94bedc",
         intel: "28a355940da7b5aeba5a076091a8789e2d61b314f06b8aed4d480e45c9865a3b"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
