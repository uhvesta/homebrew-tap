class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.13"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.13/rb-0.3.13-aarch64-apple-darwin.tar.gz"
      sha256 "06065e8f1f09430238ade6a88092fe03edd215e8a604fe239cdbe2cadb4509bc"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.13/rb-0.3.13-x86_64-apple-darwin.tar.gz"
      sha256 "533f64aeac5df247cb56c2ececb7bfb6bf40d192d1c82d4041b629ce3a91d161"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.13/rb-0.3.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c4a9308e2fc082140c8d9178352891add6e878dec74a60abb6e586dc589d7867"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.13/rb-0.3.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5bb10b53ac9d76422524b17a75f4c585fe0cf82bd12881e526474fa6014c2a47"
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
