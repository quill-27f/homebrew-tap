class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.25.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.5/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "590e5b15713aed07295a3620cde9c28fa0b47a6c5d34be54766a7d521cf7732b"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.5/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "ea7c2a6354577c39a591afb0dc3edacedda38c3ab6041ffe9b9f1d1d6217ed58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.5/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a4e3c5adef199f34a2f15106a48caeb8e625c1004b75f2ab3ae73fd9fc6d9036"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.5/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "36d194a243ab43ba11df75c4d9f9d9b9fd0d1776a77f28653b3f86161c01ea47"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
