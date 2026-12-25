class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.41.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.6/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "77747037be87a718bc6a98c339579e2bb87ee55058a4d8110cd17f95dd53b79b"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.6/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "e8eb863cc78424d2497ade9c4be8093bb40b70401914c7dda709dda95350fbc5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.6/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "47a852a3539a70c6ffb7d82bcab0af0970ea9424f0cb986db80b08f27e66b25f"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.6/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a7d466f885370a3dd6500aa59495986189a52b4c9886161bbf3452bc11a27377"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
