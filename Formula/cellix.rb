class Cellix < Formula
  desc "AI companion IDE inside your coding agent"
  homepage "https://github.com/quill-27f/cellix"
  version "0.33.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.2/cellix-aarch64-apple-darwin.tar.gz"
      sha256 "6fc8dca30d91ac698c40b8551eb45af0a5008fcc4c98c050517900ed948a89d3"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.2/cellix-x86_64-apple-darwin.tar.gz"
      sha256 "c6ac89f4b50001ea8dcfcb0db2a4a935e70bc9155ca8baaf45455a23b2ec75a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.2/cellix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4ff7d1d3895290123813d08bb3d475603c78e620c6473f6c85886d06960b8f9d"
    end
    on_intel do
      url "https://github.com/quill-27f/cellix/releases/download/v0.33.2/cellix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eb5b143dc1eb02b086d291976959832c553232b5fc1e8b1397a3d284b4f3d0a2"
    end
  end

  def install
    bin.install "cellix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cellix --version")
  end
end
