class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.42.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.42.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "99ea91f216a79b15d5de54800f5a88ac8b8961caa95db3dc681abf6e41c977ce"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.42.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "38a691ea9e4ddd4bd557555c81576c7cabcdacc888db60db8cfe7cadcb5d7023"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.42.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4f513d000724d5ca796b3cf42442ccff6673146d33352950c3a643a17061db5e"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.42.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3cb8c711b78762a7901799eb4811290d1fa58cfa7d1bbca4dbfd92118fc3d7cf"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
