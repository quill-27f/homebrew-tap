class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.41.7"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.7/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "f1a045cdad67036c66ccb3c80fad1a469190abef025639539f1bca959997327c"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.7/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "af64fb7de4ff0810976ebf890b1a71b2bca1ed2bbcd7c23ac505517dd7ee0ebd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.7/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "78a2c305d81499ffbb5a3c7a098a9579d16ba92b54d44f0a9d16d1c2fbffaf00"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.7/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "55548ac0d31b47bb75b7bc901612b85c3cab3903fcf3e9690f2268258c718b88"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
