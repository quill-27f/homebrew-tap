class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.38.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.1/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "d8893e968aedd4a2bdd24bd40fde421a53ea15bca926f6733cffd66abf1009dc"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.1/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "0cc12cfef0a5856e62b65796006e1571cf91cefa1e044bc54682940597db7ed7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.1/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bbb9a5ab3caabb3dc8e51383ce66a5752130876969c11b42a4a335cbe52bd77d"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.1/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "81e68711109289da74dcd1232576397a2e29e5e9d552829036116771e12b8671"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
