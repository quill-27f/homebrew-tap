class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.18.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.18.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "65682ec4af1dead833419026c8537dc40e616402156d66ce75bab1d0774c0546"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.18.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "a2108550b0be5d2d767858e5cf39dedb97bcc57cdfc5d56dec178215214ced90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.18.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4f80b633824403c70e7e9558336090ae5fefd0cc0a8a5f3ab5372185edc8c6d1"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.18.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ec4077ef563be652967354af2ad469015b29ec86da9c8fed0ecc356cff8547a6"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
