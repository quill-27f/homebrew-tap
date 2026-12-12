cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.34.0"
  sha256 arm:   "9b5e77d7d7016b3b48b51026fba7a8df272ee250078665d59c5b158e0bc4476b",
         intel: "6a0e7e53b59945035b08cfdf1030b6167c21f347df98fd67644a4412fdddc872"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
