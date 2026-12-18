class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.21"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.21/rb-0.3.21-aarch64-apple-darwin.tar.gz"
      sha256 "2300998f1fc09f7f35d80d2f70722bf6c051ac37d2fe731e1ff543e4b8afa549"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.21/rb-0.3.21-x86_64-apple-darwin.tar.gz"
      sha256 "d8803ac858606265397cfdc83aaa9b1c20a90f5a4e4ece05bea01e25c8c087ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.21/rb-0.3.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1ab9e13584da5f3d152d9e8e6da6e646d136d4dca14f2be6859dd5234c3ccd71"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.21/rb-0.3.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c49c1755dcd0f05b5e6933ded448db98eec6eaf8550344287b204f59af05b9fa"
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
