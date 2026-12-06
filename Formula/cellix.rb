class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.27.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.27.1/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "481b5d6c9a67eed2ef1f98ea0fdc1565470918959314e62fcee0e92213ad6a4b"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.27.1/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "bbcef822cfcf60ac8957bac96a70ac708e527dc7195c04b66610134622416dad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.27.1/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9c0817c6357caf99ac40382602586a298e862ec9fa99b1f09bfc03668f51f70e"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.27.1/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "db317b987f8cde4435e8d9d09497671dae26885f2d1141dabf8536074e09736a"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
