class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.25.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.1/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "9f284d59c6aea45cdf58559a3f7acbab8598b5c7f1a868ab533588546dfb004e"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.1/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "100c3e57a307cafd8a2bd9c442da74cd3b43722965d6300e6e8120187d758da3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.1/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2467b7fc004b5b456e6b5d01dc63f00a64eaa00cd2d70ecf7df1b74c17847ea6"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.1/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b22cae3712c9bc18a792abb0e0f14a8a4dcbcccc5509b2914980e29e30168458"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
