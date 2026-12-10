class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.33.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.1/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "91c57611a5740568486f5c7cbd63abfc261eb471b2ad56fb5a68b34f0a44beff"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.1/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "a9692a7ebce772f9e421d6dbc38f1b4798cdd1d509151cfcf73802141dac5cac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.1/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "95cf8de8750907791e6280029ec61ed509986e9f46739398f87438bc4260b732"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.1/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4d2c59d25f60247ef2e7b979caec46d3d970f9c0856fb4a6d2df298ae7ce1516"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
