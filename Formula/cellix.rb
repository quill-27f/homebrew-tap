class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.38.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "8e2e32915146630f32f3395a61af6219f39998b29358a5e1db1dd057c421c19e"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "49cb7673aeab42d027ad193b38cdda6a09175001af63e5f1504462bc5aac879c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9a19c5f8f9d421b657572eabafef9a58d1b77c0272253a9d568e696d97d0f2f2"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a33ba1ba40f5b59e3ab24dddc51eb0e83b3ebe7e9cc534351edc041a10fe7ef"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
