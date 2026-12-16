class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.8"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.8/rb-0.3.8-aarch64-apple-darwin.tar.gz"
      sha256 "fd7084fcf1872a6744d76dcab1245aef68187fc58e7d40db21082110d5a1df60"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.8/rb-0.3.8-x86_64-apple-darwin.tar.gz"
      sha256 "b720d279f3d1e1896d2059ca64ff0353f827262de2ecd8ef91a7e74f11ff715d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.8/rb-0.3.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f3ee9fadf5c8e7000b39e3c2033f1ac6ce344c60753360211dd6d62474557e8"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.8/rb-0.3.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "27df7d52cf94f60f03ad3cbe87445324dd81546049365ed45f772cdfb0d13e6b"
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
