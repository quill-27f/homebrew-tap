cask "cellix-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.34.3"
  sha256 arm:   "385c8130083fcb19eec36133a5642c97732a1ecc5f3d1d38e315df9302689661",
         intel: "5b35c11b1d1513f9f16048a36e405e80e94379dbbae79d35139ee2bd16a179af"

  url "https://github.com/quill-27f/cellix/releases/download/v#{version}/cellix-desktop-#{arch}-apple-darwin.zip"
  name "Cellix Desktop"
  desc "Workspace manager and terminal for coding agents"
  homepage "https://github.com/quill-27f/cellix"

  app "Cellix.app"
end
