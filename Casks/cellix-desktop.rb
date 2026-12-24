cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.41.0"
  sha256 arm:   "94274c4b72d69c37d335bc82562e6e068465c452f10599d49074541f075712e7",
         intel: "09929b06ef65b213523831d0cc067b141158b058b06bffad86b7ec1278581341"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
