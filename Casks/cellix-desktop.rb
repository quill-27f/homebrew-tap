cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.41.5"
  sha256 arm:   "b92695fb7055a1149fd22e43e3f2274a77d5e01d81edc702376918e766e30fc1",
         intel: "242235e092df7106078c4bf721c525041d51de4d8a7d8a81756300e69d7573a4"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
