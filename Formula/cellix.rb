class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.41.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.3/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "c75ddb5a016bb7dd33b65f081e7c58b0cfd65bcc5fc18df463df305be352ce16"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.3/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "6ae933a528396a655fe22052ec24995d2224cba21552e7ae49ac99e4b13bbbe6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.3/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "89ef41b79fdd36ed6178bfb1c4609a741e72209a9f83c92161ef3b8da563a289"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.3/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "605f9ce011b883bdd3e73e146824872273fdb5acdc42000d70d326f50e9da852"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
