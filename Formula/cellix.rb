class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.22.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.22.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "66eaaf49e399a84a4029a8aa1f67fd7efe0b5c23464e837fa35d568397ebf9f3"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.22.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "4e85ba701c8a140d41746bf8ce5d10e35aadb487ff247e9798a34e75f21434d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.22.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aee32c65d5c484a79e057a4c57158170fbd10c66bf63d6d7bef199833a92ec9e"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.22.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "133f96f786629cca04922aa5c426cfc8ade0fe2af01807383738091bf982f98f"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
