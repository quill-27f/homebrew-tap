class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.35.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.35.1/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "1185ae464fbec2c80041efaafdfc8cced75c7ad1a46be57809df486ac377ba09"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.35.1/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "f300ea140e08084127bab27d295a89d1188a32b7aee9a2d07d2b4e56dee3df01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.35.1/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fd982a2e4e21583960a81cc05af5b0f03af2856efeed0277ec5b965bf134e003"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.35.1/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "126d54210fdf042c0df96f93e092d00c40d98e030262dcddec5ad4923f8924fa"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
