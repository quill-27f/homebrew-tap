cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.40.0"
  sha256 arm:   "cc35e4435e398118386661692ec3fcbdc637b0dcb06bf05dd0546ccc96c865e1",
         intel: "bac6025636d5fe2ba0de7557d92156f149890c688ead1cd2108a27fa8dad25e1"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
