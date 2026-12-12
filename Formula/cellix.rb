class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.34.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.2/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "07c0f9a6e02946ec0b72d8705b7cfd934982f622220b7e517454534485e6f1ea"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.2/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "9deb3ac3402a975d0f4f09eace71e9a6f3c76f612f2395d5dfe690692c91fc28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.2/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9348ed219aa2d99861996c514cd7ccbeff48edf84ab3bf86f2ff996e735f5d4d"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.2/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f5b7d0900ac24f02bdfe0b5eb7525b58bfa947d63ebf1a0d96850bce279d636"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
