class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.42"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.42/rb-0.3.42-aarch64-apple-darwin.tar.gz"
      sha256 "e7b5dca4209a3b1e3b8a2d24f565e792cf08a008e4fdda3a9cba135beb260380"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.42/rb-0.3.42-x86_64-apple-darwin.tar.gz"
      sha256 "1073372c58eb17b33b98ec9f3f602925eaace286541365cd7e01235180ce974a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.42/rb-0.3.42-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "781871df8ffb4ebec3d0c7caf435779b14421fd42a8f98188a01d793930c8383"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.42/rb-0.3.42-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9822d9900835dcbd86ca45a235e4e62834be445c2a93fd2fedba14009d8cbf62"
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
