class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.41.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.4/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "6f6c91209c2a6dbfe8d692f61abf6e9be1a0b5a80b89572bca4a98a20b52d19b"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.4/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "4015c798f78f6089629528a74e5429e678905b6419aa64360b7f83a7870d0ca4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.4/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "879d1da314c057cccb8141034bd576bcac7c828fc25734c6751d6a4f48a7b932"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.4/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6eafe40055f71326f268ce96c8c7ec4cfdc6c52fcab9970b8093921f4124fc81"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
