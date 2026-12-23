class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.40.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.40.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "cc17256b1e9e64b0db71afc4b6256237d60fc1aceaee72b63446f36f102e1957"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.40.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "6bc5aef53cbdb08e37d74c3d09d4260ef976542e828651b39c096078760e9b71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.40.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6c2bddbf51c9eaf7d4536aa8b95ddd4082f2cd0a1adae8e49a41a02d9f55a284"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.40.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ce44abb8b19fa5cc9f5575a16629a643c07e96bb6ba0adafb878d52a1b8ecbff"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
