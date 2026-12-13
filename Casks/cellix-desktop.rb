cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.35.1"
  sha256 arm:   "93941a5e85f901c8e50b35cacc2481da563ff5de9d1d4278366e6039adef8213",
         intel: "1c27741db9feb85b52a5c0b15c7ae501976a00ff0db967e59e06f2c2fb10e582"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
