class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.27.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.27.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "68549a0995f39b3edb057f733a833b335d0a65cb7c5602ed985dc882fbfc2217"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.27.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "2ae7ed9f9529beca85e449ce8ff5cda6cea0191e1a8c9435824cd07c17cbae5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.27.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c28883d08cccf47bd9c8035c565869bc4d8f32a9dcc0de92024b78b68511620b"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.27.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f7f266cc7f84235ec45fd8c341cedea89bea6e6173dee24d2b709a9cfdab8f2c"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
