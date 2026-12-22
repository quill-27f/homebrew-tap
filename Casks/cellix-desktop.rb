cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.39.0"
  sha256 arm:   "02655e3e5e25568a6997c61cf51fb5984983145647311588644cfaf569149613",
         intel: "6356d018a5f24324b810032552520eda6ecdf5f04c639b0d11b4358235645baf"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
