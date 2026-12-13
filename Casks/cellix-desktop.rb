cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.35.0"
  sha256 arm:   "4ed1ebd0ef933abb96b4478b4d0eb5f90618e9e297f1125b030663627a9dd591",
         intel: "295e39bb3945b2f515a984c483332d46e32361b9bc7bf1ac0688eedc7651141f"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
