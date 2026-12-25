class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.41.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.5/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "770e010e40a87c8442e3faa247402f003729c226f5ba3fad1928afc684ff94ab"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.5/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "bba0842f434f0fe4387c511149db923ccc2d4f742dfaa4c28643f846eaf5755e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.5/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "964045ae0672fe012ce026a7bb4e543d2168d8bc5c6612addd9ea2926a04d84b"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.5/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "72e483787431fd325cc4ab72c50fa0b317124bce9bc8a5bbb9dea58090d3e771"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
