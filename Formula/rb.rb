class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.19"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.19/rb-0.3.19-aarch64-apple-darwin.tar.gz"
      sha256 "bb37027cc020ad5e8ddba6c9c1b9de9fe178acaa79a2714c2bbb3d4c8f06dac3"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.19/rb-0.3.19-x86_64-apple-darwin.tar.gz"
      sha256 "23c1ce6b22fc64efd196117ce7efdfedc86db26f90b672d6cd14eb870527816b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.19/rb-0.3.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b782ed7a0d68ab638c9e13fe548689e1367a0d413181112f105c2555eea6f94e"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.19/rb-0.3.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "44fdb466a1af6d5d797b850d908f3a4651e3932c76f62d797b26b16376895546"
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
