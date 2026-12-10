class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.32.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.32.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "7bcfcf745bdaf671f7574e3e7ec3872fbd70e84a9920bb843a2770904b5e4bad"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.32.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "23302696d6b4bfc473b4b7bbb94cf8393ea6aa002696739382007e10ba1c7dd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.32.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5458aceb4dadc49cd890430ad3f2d36861b47c781c9ed03887200379873b066c"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.32.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "70105b3d12b3567f289fb99b3d3d44fdd54978ee4c4965a466fbb05909eaa523"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
