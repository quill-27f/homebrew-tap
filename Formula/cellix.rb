class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.21.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.21.1/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "ea34bf3273b22eb7e0a32b0b42432804b88110b0fcea0b99eeca53793a9fc1a6"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.21.1/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "01296d9a74c94684b6143d9aa1ebe5e4ffe0aae0b59c3c91c42dabbb7ad8b4da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.21.1/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2bcb4b8d420ad9663df41e734e66a8dfdccc597faa6d3160ec2da69216fc8082"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.21.1/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9e568dd9d84de083f3f2357a0f121b23aa981272e6740deb66a1ad8515b26d4f"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
