class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.37.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.37.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "b7ae78016aff35b959d94ed3262ddb5cf94e723bb0ebb399bafcacef8993d0a0"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.37.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "70b9d80badfa41b991bddad3c0f08840e2db61c2348a09d5787037cb981316cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.37.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0a27110d7bee2d85c5b2506c352bec978132b60af642877eaa8e936341ed18ff"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.37.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ade23503203083ee28c2919e23babe9371d333b6e3f8e965b000dc5a2e2ec8b6"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
