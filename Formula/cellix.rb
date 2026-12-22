class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.39.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.39.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "dcdf674a7f836b3b9a3dac018f9a0c7b249db8ea779db76199d9c6aafa16d169"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.39.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "8b6793e161bbc10a3b1eee302e979851c45b4a005c4840ec92c3b9f811faf3b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.39.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6c3fd06b4181c6dbfddf47b97af3844a4c93758b98b0629f9cb59402751ee8b2"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.39.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2b44a42a3d5b10f2b5b9989c04984690ce1a1deaac82c29b43350ff73c10dea2"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
