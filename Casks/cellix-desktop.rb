cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.34.5"
  sha256 arm:   "8c07dd203419e3848e09cbeaf73a98acac7367f0f77bea6caa4e67dc8a6e57be",
         intel: "5ee5744480ba7498d08bae90c9ca72eda918201b6b60d063d074ba1cf5354dcb"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
