class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.20.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.20.2/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "07bc58e0ce14f9ebf0ea3168c66b71b3687152d820f4d918fc9bbdfbcf97eb72"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.20.2/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "d4025d7d7f829863bd353fc0f49cf274b126c1186e7c1c3f0ebddf2699923962"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.20.2/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cefa7c0f3bb1a88d2aa28d1b70a4baf3a5f35830d4c46d0d1dbfeb84e10f23a9"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.20.2/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "60a85f54a5c351efe2ab769df5089bb93ab319d3f4da13b73707033b238848e7"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
