class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.28.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.28.1/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "148fd47d87d8e31805b99bf227644ec646bfce5f88be7dac18e9ac4fef5a38e0"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.28.1/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "fa4c858fec7aee53740c3a40798c92ccbf78a62bf8940b1cc9500b11e3af88db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.28.1/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0b012b39ec1d85d71b16c3564bc02f0e3bcf8b369ad927e6deb462e04fb2bb7e"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.28.1/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "62682a9eb4254612dbb1710b6e5a22f0ca197d931bd26173eeddf0f5fc6568b3"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
