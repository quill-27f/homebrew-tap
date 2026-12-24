class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.41.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "def4c85b4a689f48fe424bebf95777794fe14688b69e05ed6a17cea4e63748cc"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "f5714117cdad55b9c7074cc1023116b04dbbde483ec93e9477bd6f84a697dcb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9ce8920e26484ad545810679aa38b2fb6aa504d1edbd2a70b3dcff2eece2a7c1"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b528daa3cf9076be39787891a7b1510ba45df45a08a99bfeac88906245f39a3f"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
