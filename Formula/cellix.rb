class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.28.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.28.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "2909ec8966f381debd0c7418844882d50d3bc4c3e2c97c1f53639b5615691719"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.28.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "1d9eb921c7054ea7bb398853e137186d989793d906e2603130ed3452c23f0508"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.28.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a9edda6162dad2afd90e6556623bc4eae0c66781ac7310cb6097b55edcea6374"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.28.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6d7f1740dc2a8cfbbf6a065f30ade45d742b6345f429df02ddcdb0dc4a298a9d"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
