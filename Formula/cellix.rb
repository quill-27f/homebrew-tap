class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.33.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "eedc59b2dc964343ea99049d042b5d22f86bd7d8882d1871257d10d47d4ce5eb"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "720d419fefd168e80bfabb5da67800041096db2ab47ee53c2a586b7d4cfc7885"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d92b7e41c84dbbdfd5f39a0dd53aed6e934a171c4d36b561b10e80309e0a65af"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9da9135150115dd25f969759caa5a185197cb4f219cffad2926d904efa97cc52"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
