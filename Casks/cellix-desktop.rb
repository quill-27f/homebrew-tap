cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.41.4"
  sha256 arm:   "4efd84051713d3aa6c278359abe85b97ea7836d71aee6ad6a1d80e347b9bbc8a",
         intel: "261403192bf91629f4f9082258e0da4ac8da5833d6396380d666fd2f2b44bd9f"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
