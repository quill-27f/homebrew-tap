cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.39.1"
  sha256 arm:   "c6a6c3c1c3703392cd55a4570955df20411acd32b020b266f0fb2a2591abfeb3",
         intel: "3d6cb825f49c7b3cbd251f26dc842192fee23726a43e592a58fbd7433748640b"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
