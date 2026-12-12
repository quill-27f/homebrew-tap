class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.34.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.5/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "03718e9cd98b45433a18eb22d327c2ab7a5d4975ffcc1843bef0d6963e5c16b9"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.5/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "7e5ccdb529632fa997c4cbd1d47241b5bd01283220c69203577d6565e85d0fd4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.5/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "be5b6b842d6acbc2e7fd52a08663a89dea5a23d990efff756b2d2299cfddb727"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.34.5/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1e6237f92057261ae30715d1e534e1d87a268e23290ca688139d511be02e93d6"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
