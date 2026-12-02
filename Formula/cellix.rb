class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.23.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.23.1/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "43dd03c60e6f9cc6de5f607b8b5a5ee93bb429aca4966eb395c0c49db43617b6"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.23.1/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "7e8778ce8457a3461af1a71669a35f1d7a96786c13d7c7f84df1ece1a24c06da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.23.1/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dd94ae32ba31a804fde7c95df2247c485476fdf5e5e6566d51602e41981812e1"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.23.1/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "240342573b4a2cf4d379dfa7dcb8fd24b39db16895a680b4b2714a294549994d"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
