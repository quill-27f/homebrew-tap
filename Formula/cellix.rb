class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.19.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.19.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "8b00c237a08a29e765e57487c69edb29b448143aae1ef2514da7b062c0a5895a"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.19.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "6b1a04d8acaaadcceeb5bb8c829f9385efd15a34f7112fbdf26df8fcb6caec77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.19.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "93c9e8385c95972ff60088e3e65e056e27734013fca10e625ac74d1c768f0e28"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.19.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4aa719e51f02f22631d7f6b95526da1ca93140055d047d56555364f3becad10e"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
