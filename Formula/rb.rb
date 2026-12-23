class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.46"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.46/rb-0.3.46-aarch64-apple-darwin.tar.gz"
      sha256 "a3f8b005ad5e953c514151ec81ed393741e013de483e291a2661049d5618bdd9"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.46/rb-0.3.46-x86_64-apple-darwin.tar.gz"
      sha256 "f6ebea7fc6d9036f85ae1bcc3f4496f6f245d8c951891dcdabbef147ec2e8455"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.46/rb-0.3.46-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef95b06c53527395a8f6286410442e01d258ea3f9b83b2688d346dbe717e0f3d"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.46/rb-0.3.46-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f91b4b12296754dde4fb8ffb9770209a8e73cd3e241fe3a2fabbbaf110ed73e"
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
