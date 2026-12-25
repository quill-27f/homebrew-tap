cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.41.2"
  sha256 arm:   "7ee947f19253bd6e4d014c3d2fb41884b9079b82327b1f469b43038dfe33f076",
         intel: "4e756766d0d982957eceaf62cb59e6c2d340b1de229256d05937bd7681d3383e"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
