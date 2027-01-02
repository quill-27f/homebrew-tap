cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.42.1"
  sha256 arm:   "624bdaaeef0bab3f0800bd4f8f5ebb50c040adb83b4d7d9487650116b7487b39",
         intel: "bedf213834d0763f6a7c37ecc908ab0ae8227fd4945af53e99ac615624aefb8b"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
