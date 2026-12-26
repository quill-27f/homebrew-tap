cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.41.7"
  sha256 arm:   "64988a0c1af1bbdd8080102c972417170bd5e459fd48b00346532ba981902ac5",
         intel: "13848e175fb391f04a550a409567dfec29005a5f8c9adb1a93eeec9d01318eda"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
