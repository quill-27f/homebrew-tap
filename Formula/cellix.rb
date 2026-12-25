class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.41.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.2/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "1a116301f7baea54846dd0ca32d3db2841a5eab7dcacd5a2f7eafa31e835ff5b"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.2/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "809f724e1c7992a96041f22aaaad2bb9a83c2ef532fe477f1138595eb6793ca5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.2/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "82d106068076503434424e67af9a3b68b197aa452e9c0d73fe8029bde13880b7"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.2/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fea12c2105ddc5b34c7bee7fe0c863d0851b95aeaab8147dad17995a60ce3e3b"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
