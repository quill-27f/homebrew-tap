cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.39.2"
  sha256 arm:   "b283fa72df0a1a8663fe94d5ad8de786f1b711190df90319a6af25b2c2768a62",
         intel: "eabef94ba4f2a07fa556fc53f1adcde30d2bbb68150fecf86a019abb6747c83d"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
