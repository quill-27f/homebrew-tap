class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.35.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.35.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "a2353b56ec10af574b60b8a2326a669fb8884d6e0212b7863a022f6dcef9ca25"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.35.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "c374f23aa277479650880b10de423c38f9c9e5f2baa96be5f3bc777ccdbfd750"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.35.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "20a0aac4c5893f64b2bd7b624f67dddcff5b9145de27a4d349f6b1cf6b86d44c"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.35.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d7c641db827969d2bc070d833f08158c86044d9f77f281c863c7b0c6e1f5a571"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
