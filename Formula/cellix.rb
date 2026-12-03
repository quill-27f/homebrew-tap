class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.25.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.3/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "002474d1b6a6b6c90d96ef4cc8f64c72d5c58c404196758465272a28fede29fc"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.3/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "496dfbff2e0bd4cc5aeba94731beaf54e5928bb5f1b300a8b5f766a9fd7cddac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.3/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b14399caeaf53242f0b1918c8646991231bcc6bc4aa9f0204273cd47b29fea75"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.3/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4334b68970961ed066f224bb5e8f420bd7b72485b9477a7b1dbc2ea9a5debf1d"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
