cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.41.9"
  sha256 arm:   "bb184d1a64bb93134cf76c35dce03a096f33eb5a9ea56629bae1044bc83a399f",
         intel: "62a96a6acd3a96d26b0871f007b0d8600eca741d683e7ad535efe6f1c2dd1638"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
