cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.38.0"
  sha256 arm:   "9e6ab889a8ae70f2387426281cb635e438bf13e1fcfa7ee9abe21902b7194497",
         intel: "b6ef2a27b39e6d0686ee57525bc7d637f50c8dbcda869b0e441cc158e85b3ca7"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
