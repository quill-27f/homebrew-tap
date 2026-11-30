class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.21.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.21.0/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "01fb2827d04520929af62523e185315a7b40a505c2453876e67cc0b00d3560d3"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.21.0/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "056a7062148b63be6e4ca3978821e038f6dbac17ab585d4590150543733d9fb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.21.0/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a41df490511bd70e83d07f932fa7b8cec9f8b06d5202e089ff631ab386fdffcc"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.21.0/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4c99759175bb1b858ae8e6470bc8ec269f17ef1ff2c00639f92a096e47e54977"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
