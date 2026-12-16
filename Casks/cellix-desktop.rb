cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.38.2"
  sha256 arm:   "9ad43dac95147abddd73111ea47fea27fbe13a3396602d0f65d2cdb6c454f727",
         intel: "34c3b7e5f0a312a4aefdc55c60a9c3af50cd2363ac9017ee336f848c66612cda"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
