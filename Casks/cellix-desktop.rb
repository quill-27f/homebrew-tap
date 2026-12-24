cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.41.1"
  sha256 arm:   "b88781c44d18d52a1aece91ec336a34ce497d6ccf600cccad69617ef62ea3627",
         intel: "a2ce0216b620abd7e2252d972c772490fcf40c693ee17f1747166a177a16f2c1"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
