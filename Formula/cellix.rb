class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.29.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.29.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "2f3307ba60ee7ce38a610b48199d907ac8dd2891334a93219e462f97b4960cbf"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.29.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "6d79a71ca9ea7063dbc122f4a8f8572d98746e818dbbb853175d1da0c1b42146"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.29.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ed49d6ed1482df7cf173b27121f81b2a646573c2de2ee84b1cae9980670c36fd"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.29.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bee4d92b8e7eb6d20a11f55aba254c64209e2d5111c275075cc69666abe34529"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
