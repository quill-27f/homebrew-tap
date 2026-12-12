class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.34.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.3/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "28221ee55ceabf1e07e258a31a0b35f2bd47d8b50d11fad96f934be1690e6965"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.3/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "099a0095e4996bc295aa8a920ab84298abe8082b8c7a0fa3854177ca1eabcdd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.3/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "98b2a66ba3fffb62413ffa32b56e99fda0ba707a09977f3dc9e4f3375a472d8c"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.3/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4cebd418d61f5e8aaeb96ab64d52b75dfbc6da3154decb9b66aaaea6b3262d5b"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
