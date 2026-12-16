class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.38.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.3/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "ba1e7634977730fa3cf014157d2c7ae711dbf7fb33e9856adb2f68b35c6c85af"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.3/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "8f2c7507a7cefb92482688cbdf4cac5033286e5087e3aac05aa5f2b0f4a1aba2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.3/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e8ca13b17f7bcd52543fe3a205687896854ba2ad6db6238ef7b907c64c7294fa"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.3/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "391469ff7f23f872dd16a54400fe9b9f489e0ccf8e7558c4ebd87d53afb3b346"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
