cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.34.2"
  sha256 arm:   "c4f0054726f8b2b052e2fbffc3eb68ba564b773a28436276c6748d62a965e48b",
         intel: "fef0694af08cf532932a077808895e1c16fa73ad8e57def0787900fd66c86bda"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
