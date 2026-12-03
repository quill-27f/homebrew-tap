class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.25.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "88bf95b7f82a24325fb65161205290a1a8a60a2b39b8fa616c66b4c0e97eda6f"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "c64ee7c59cb5cdca30e2a38930c35f55cbf566bad2c5c1373120446db26353ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f759f88a80ab3cbbe20f64c77e053ed84e065aadb21fc814694fa74b018fa25"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6236d5854e9a3e28d7b1beb1de385233d08ea69a7c76df1fd278151d84cba922"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
