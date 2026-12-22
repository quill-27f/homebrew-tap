class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.39.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.39.2/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "c5aa01cc89a6fa37942badf0d834e83ee2b133031b440fd0d2c456c502478e7f"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.39.2/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "eaddb330981d348c19506cd6aaafdf40528064e1c1bbeb05577d1a36cd3c9739"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.39.2/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c988f8020ea3ed746e07e5499e1bab69a4634b64b687d0f98ef8eed2b637b7ac"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.39.2/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b5c50b0707830ff44e2e70c99a89bee075e2b0aa94f4c7b4a4f4257b4284fa8a"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
