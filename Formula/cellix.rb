class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.20.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.20.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "d1bd3aff440f9778466eb0132adc6855152d3955e4a1f79753c765166acec062"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.20.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "d78418dcda6a09c0a71d149612344c4c6c9c74dce129956187dd26a66c2c2e58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.20.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "458bf7872d9083a0701d0252d0e31c176de7cd695bcb3e1f0ffc9e9037501f02"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.20.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0e1d2337bed3b53bbf3618f208e401be806a4d772e735595e43b8b7212b12a1c"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
