class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.34.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.6/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "19b342a777141db299203cd15fd028af85cb0b83d3be75622c4c873900db06e7"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.6/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "72dd7a7f2ef2ea8648940d4a21a87fd582f0940ae114c43ea125e6e1a9d21b18"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.6/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a37e2d15cf8b8e6e550112206c8cf2566c6d6d66dfd09cada4fce7a902180dd5"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.6/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "258bee7193fe1291ed766be83df72fca623ed8665cf3366e58eb208a2cc021b1"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
