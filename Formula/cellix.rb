class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.31.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.31.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "32e8d6860b403c925012434cd02195539f13d52e0109a877d1a8a60b09230a0c"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.31.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "15cb74d48f914aa2ae1fbc8e53da960df6a027965ff2e0333f30c1bdf5ed205d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.31.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e499edfba098d38a8ef83a8ad79e12cb296c964b6bc3bb374e10449fd75fd8dd"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.31.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8ab6e581e21af707ebcb9851d5952b09b6ab05b5c6f8726757940dfc9b693b34"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
