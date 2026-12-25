cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.41.3"
  sha256 arm:   "9bae2c509eef1a05c634af0bcedfd1ce606d2673d1afeb180b92829537a886db",
         intel: "29b6c9d2a276584567e00288930979f0b43f8db8ac32b2a68df459976602c97a"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
