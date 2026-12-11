class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.33.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.4/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "084805d03796297f15b2df432d869b76ae26a28baa6a02629d66a6e642ef6f43"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.4/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "316d76c52119eb4e68b74fdc51b56399b5fbd125435fbd481404493933f6b69c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.4/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0fcc63e0c8f23467fbd10a48c8a87d8de8741aaa9c1c96e38baea4fabbac4da4"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.4/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2f61bca54903de26eb53ac43f9d5309bbee033404637e4eddadf516375afa7a1"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
