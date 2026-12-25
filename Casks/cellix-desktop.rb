cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.41.6"
  sha256 arm:   "dec3c6366448ec789b3e19f44cbd422658dee388468d4a79257f7ba7b869d80f",
         intel: "3e2544f02ceecf56bb7e122d334ead53340689365e754cb8c52839d002919a91"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
