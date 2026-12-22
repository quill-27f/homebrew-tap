class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.39.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.39.1/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "3bf4d89d26f6dfa499c130386bb468f876e2778783d40b17822f0471dd1752b3"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.39.1/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "aed193ba8873b5f10263d876f97b1190670c054c36b3e001f5b3ee0479eb55e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.39.1/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a7b698bbeadced99009b45b1c10ba1179b21bcecc629da0cb7cc2944bbce60f9"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.39.1/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "11cbe76fe9016907fbe2afc1eab637f7440155cd5a6a08030ab5dae5fbb8dd41"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
