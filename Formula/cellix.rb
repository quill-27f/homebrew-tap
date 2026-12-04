class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.25.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.4/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "1374b2478438b5737217ba50d83c297e0a3af17eb8737f09299f1090fed6eb40"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.4/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "f5886ee234f1ec66040d70c357c473a0d4341c1ae647fd92e972653a29bd273b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.4/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cb355e37af710856360f83973d4f4658cdbc135909ad1eb630c20cd38d171afb"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.25.4/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "55ec78e26d49e2f4e4abbd46364305d937a9bd57753e7a4080269ea9b50a7e97"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
