class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.377"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.377/bloodcode-0.1.377-macos_arm64.tar.gz"
      sha256 "bf2eb0a102d9ad3c3c958720628dfc69949d58f333447162d7c8fbebb42fca08"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.377/bloodcode-0.1.377-macos_x86_64.tar.gz"
      sha256 "b670166de540e5db60262385f9daf59c645930079deae97623f8140006dcb00a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.377/bloodcode-0.1.377-linux_arm64.tar.gz"
      sha256 "997e8af675a6d1ca128382ac1720a375e1adb6ec1bd902bf89cd39ff80e26754"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.377/bloodcode-0.1.377-linux_x86_64.tar.gz"
      sha256 "a18ac35a9741c7c823afcd5a952bb64eb8bb44c855d7b363312c7ec6971c7a45"
    end
  end

  def install
    bin.install "bloodcode"
    pkgshare.install "grammars"
    prefix.install "LICENSE-APACHE.txt", "LICENSES-OF-BLOOD.txt", "THIRD-PARTY-NOTICES.md"
    generate_completions_from_executable(bin/"bloodcode", "completions")
  end

  def caveats
    <<~EOS
      It keeps what it has in ~/.bloodcode. If you have the Rust app it was ported from, cheaphand,
      the first start takes over its settings and its Copilot runtime, and changes nothing there.
      Otherwise it offers to fetch the runtime (about 250 MB).
      After an upgrade, run:
        bloodcode setup
    EOS
  end

  test do
    assert_match "bloodcode #{version}", shell_output("#{bin}/bloodcode --version")
  end
end
