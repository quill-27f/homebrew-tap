class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.42.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.42.1/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "eb987b964daf915c96e3f3c5fff1f4955968ed0d6161b1e325cff091220f0066"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.42.1/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "1070f5461cab545a8f2ed6f09f312837452899cdddbb53d6e079a15357e33abe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.42.1/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "300e6d139e44d8841cccf68295ea65287b445406f3e8f83df2291b9b2662371a"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.42.1/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "71fc60da84bfe8051c0ef3987fb27835511bb64963b7a9a4ca85cbe35bcb4293"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
