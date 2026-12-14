cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.37.1"
  sha256 arm:   "97913ed5bcf69499caaeafddc1131421de656a3cdb65636411596a4358bc6232",
         intel: "cf2f334cf4a36a3f89cfea9ebcb4b4877bb3c47f5edea86ce5e24d91c6c585ff"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
