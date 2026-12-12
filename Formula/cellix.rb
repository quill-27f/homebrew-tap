class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.34.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.4/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "baffb44ed2d959be90197a07f34ba88c5c9cd73a6d759e4c863b488ff6aa74e0"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.4/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "48283eba812991e1ec2fbc1721d3c21d1303935d18fc92e4c0c1efd4dc42e827"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.4/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a28ea0a8cadd7c0596fffb6cf694f561133129363d749aecc57a5394547e347c"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.4/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a868d59fe2ca32c02e2d4d57a461f85f52577b34ee33e82520c8b40632fad5af"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
