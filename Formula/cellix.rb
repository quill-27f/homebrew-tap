class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.41.8"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.8/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "fc350b0cad4655797b35ece82bee9d87008b2ab42a8bffbd60758a0dae91953c"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.8/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "a885b190c9c5592578863598b3807bafcd2c676436298898eaa068c981f4a4b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.8/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "732da969f57fafa03a3397fa15c5be6f11ce92428ddd42d1022b770978888251"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.41.8/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fb1bd30bcc8d710e1d2cf563450e1743098c370d4772547ca9fb369e2fbc9a97"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
