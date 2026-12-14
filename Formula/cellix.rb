class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.37.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.37.1/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "d77a9e72136fe3a33d041679b32441b7b8cba9cc1631a4c3bafbf078e3fb90a5"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.37.1/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "0476d34f36cf4356e35f00098ac0e3d5f1390413ed4817ad76b5ae6ea5e2d330"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.37.1/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "09aebe936de3a64333c792ddff23bf7baa52fbf937bd6d36a98093db7562fc2f"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.37.1/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4d3a1365b6a5cf6be9d06d953d4837056aed38047132626ba5a973b62299538e"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
