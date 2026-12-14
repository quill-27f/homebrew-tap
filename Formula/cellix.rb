class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.36.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.36.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "2923c7228091d35260b3504b13a9410292c2b399e46305fb307d78e922539f68"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.36.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "d21011c5528a39072df417809cb6c081496b0217fd6df3d563b29ac0ad39422e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.36.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "95025c8b7f7eff3bdb4544053bc8fdd0a881cfe0481acd1a7d8ed646adc545c0"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.36.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eb4a9c39a6ec9ae1bf31af91c48c5062538c770e3115a9c3f444b4ba45df47fa"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
