cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.36.0"
  sha256 arm:   "d6d2fde510f87c783daab2b813c6393a7eab8e25b3534319901ace806587b96f",
         intel: "dc92dee221a2380cc0a0dc254dfd3ceb35b92c085b9bd668f6e1f561ddb984ce"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
