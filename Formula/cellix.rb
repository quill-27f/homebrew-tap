class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.34.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.1/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "f8fda62e9a1a49ef8fcafed9cbf070ba46e89b91080cd22f271706fea0166266"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.1/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "2858837b8d11480e5f5011024ef679dcdcf2094247b432157e26500da8894691"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.1/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3fa1ba207b9a38751f91d0065fe3ea78ad39b58e43f620e0abcecb83751f6c24"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.1/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "de29551b6c845aaa14834013b74737c27191d000c7d27239cc8602b6d81c6a8b"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
