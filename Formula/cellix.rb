class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.30.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.30.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "de6337b428fc0b8a6985820c7a0ff95457b8531560266b9b98b4337b3acd697a"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.30.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "ad211d71342482bb1ae3be7bbfbb6070fdd8bbe7a99b94272fe810af747a81f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.30.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d9abfcd2039b5d3a788b1b364cf762cf5acc47ef0c67382b0e7368ef858b3176"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.30.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0da2db3157b06ed5616d0fbe9b6aedfb3dd255d37700fea927a36e0d247f3eb7"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
