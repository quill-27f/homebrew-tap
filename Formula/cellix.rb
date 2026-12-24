class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.41.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.1/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "ee3f9893393bd5d512752e755ab4f79a2bc474d54871d680797f7d2a05da1b18"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.1/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "92968d5345c1bd564f2a6807ec31bce89bb17c7f4cc8147d13401a0110a9d071"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.1/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2303a8310548dbfedbe94c8c177c4e7d6d6df89ee609e8f537000e582e4f0e31"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.1/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f1ba0ed7fef9ad59bc5c89001b1c9ab627c31a2766c4432da3da2fd8cda9c88"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
