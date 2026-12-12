class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.34.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "343df8e40af575d3664db06d02294d3bf58f71212805c902bba84967cfbde07e"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "4481e85921bf3d803cbe76de65455d12b5a8d3f717fbfb2ceffe8c7023024304"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c1de047cab9fc0c0c505c7a3e0ca83a1db7cfa9ccb4c073a49fce37bb35da64a"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "540bdabcd2750254cff02e049a7c2c5bb079aedf6a9ed87fdc2f991eeda24c69"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
