class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.20.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.20.1/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "59294b1484424c6e3a503b31c11b005cce1c3d027908e519eaf16d7726d5920e"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.20.1/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "30bacf164726e37700ea2064aac6b97747002f391f1de15522e54ff3ca10935b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.20.1/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ac85397d7fac0dd4d141b08727a9ed4bd6118b1e605d83e2e9f5869af080f7de"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.20.1/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "db3a91fca6bd37918be5c871dcdfe7300e1e935f352f525a515d383f562b37c6"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
