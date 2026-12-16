class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.38.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.2/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "bfea73b899f4364908b46656f756ffc4855ae79ce3e0393080b6683d4c456835"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.2/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "ed3153051e49ac9620daa140c129af0464eb6dff73b9390dc253743cb539d296"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.2/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fcc7a79152ff7840f2f3d45e12bc32d7f6449e6f0ac0ba25f3f5ac042b05f587"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.38.2/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c74233529fd339898cd2d7f82b72e5912f20296568c591c01b8fa16b71f5b07b"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
