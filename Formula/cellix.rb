class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.33.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.3/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "1bdd6c51711412ee44ab6e6c38b2371a434311216fc2e1d02fd4b949f56f3aab"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.3/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "58a7849ea2ea36c0add2f4ce359333251e07aff896b19db966ec7dce73a70d3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.3/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "825952327e25111e60384c2170c5949f474348f255b1bd07a6ccbeb1a3c1ec44"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.3/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cdeaf1849010bed4f0500fa8ca5e397d35b8d9fdfffb3c4a91d92d8b649d62a5"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
