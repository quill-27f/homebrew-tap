cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.38.1"
  sha256 arm:   "d55c48f13f3da8fcd0978a195409e641513f4d734aa67490982c514966becd51",
         intel: "ed065b6fd5c7394cff10a14a98a0278af1238538412744b031cae957c523a83d"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
