class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.40.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.40.1/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "b9d093f7aef04350f0d073ab91735be1afc9f2f3d1d453c2ab6fd46fa9e88c81"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.40.1/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "90e7bdf9cd9cfe8efa919cd6d5e27ca95278a052cc1d0dfc7b6bf6d041b1e9ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.40.1/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8071399747eeebd76c49daabc6653c3694705d684e2263d384e8296c2ad81c66"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.40.1/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d898a147155f8d50c5dc2fd0c9328e2963642ccddfd0965cbf0afa393bddb48e"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
