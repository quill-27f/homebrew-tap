class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.23.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.23.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "b48922a6aeddc52e7460dc07095a4296fc7e30d17dd2571b12f743af5af43759"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.23.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "247b78683835bfad35257c2bfb39665ddfff7277c0cfe3298dc508053bcfd0ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.23.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "20b6f965b86535b0fda6e0224d931260b7d14a086f14a995e3ee5bc6c5bf4cae"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.23.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "53ab6d6f6d28ac2dcf0c7854c16abb520a554ebc494c207c59d6b0100f105a8b"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
