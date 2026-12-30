class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.41.9"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.9/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "823f25121cafc5d591400bc684501869ffe7715365890f1a17f575f14aa5997b"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.9/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "491d2e98d67c069b13b0e1eda858e40d824ad17b3c242634460309e4a7941ff8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.9/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a8ba36268bbde8aad54c35b3f449d5f1237f2946a53873e23ec1ea3b3a136202"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.9/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f8ff74286a6d93702a5716f15bf506ca96e241186bd2cfa1c0ee1ed2d9e0a3ae"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
