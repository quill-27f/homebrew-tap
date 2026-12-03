class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.25.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.2/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "2004a402c67da72995dee4475a97665a434bddf2bf50ee756ed665449367d6f2"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.2/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "ed20d3c1e658db2d65f132140b6eb46de00dd63a22662d8dfa0160889d0addce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.2/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "927060133a0d85dc2cafa47e01af9cd099fa9a07fab07debbc50cb35128f6499"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.2/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a078ec6cf046412f05065afdd767620231292b25621ada7c2c05ed8be95292bf"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
