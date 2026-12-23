class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.44"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.44/rb-0.3.44-aarch64-apple-darwin.tar.gz"
      sha256 "f07a4c3456acad5f5e0c0eca9befb4cad11705465d097b513f91cc6577efcc89"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.44/rb-0.3.44-x86_64-apple-darwin.tar.gz"
      sha256 "e9178e8676c133476079b06842003767be126e0816947261c7d064d10c3a6270"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.44/rb-0.3.44-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "782afd57cf6649d65c4b6986bec6b158a1c92e698a6eaeba5bb41566b1c3ed73"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.44/rb-0.3.44-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3517f4dbae0a06651d86174983007dda862ea08b2c69cc604708e2d3e5726276"
    end
  end

  def install
    bin.install "rb"
  end

  def caveats
    <<~EOS
      To set rb up in VS Code, Neovim and your coding agents, run:
        rb install
      Run it again after an upgrade, so the editors match rb.
    EOS
  end

  test do
    assert_match "rb #{version}", shell_output("#{bin}/rb --version")
  end
end
