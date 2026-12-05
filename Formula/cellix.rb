class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.26.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.26.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "438b71782757133c62d8530a6f75a3743de7df546a0706b0ad0c1126c1194cd8"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.26.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "19237ea35bfe3a888daa4f37d20f7f396d01f654dcc0e72311b5036ef849abaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.26.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dd473510373aef9b7df95dac23c37a610ebfa6321823311ae3fbc73f11658985"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.26.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9512ef82323957cd11fd88c618fc4ece9969bb2600f1ac2a2da072df2e73669c"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
