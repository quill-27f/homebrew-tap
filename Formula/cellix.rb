class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.24.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.24.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "87aa12d88f163367192814bc0d83785690cd7a090e9e4cb13b606047d801283f"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.24.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "3ed4f97fac03514d7fe9cd51b5bff0d4f18f111073b23b1769d4c5d845ac044c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.24.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f27eff63c2dd4c4dc1a8d7b72fc96700231045497a68cb198dd45984e89d153a"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.24.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d8f88c574018c6ee5d7c3ab67cf64daa710fb83299a436f4e27c4a94f968bc24"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
