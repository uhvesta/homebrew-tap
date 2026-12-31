class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.333"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.333/bloodcode-0.1.333-macos_arm64.tar.gz"
      sha256 "80aee6dabd14817c939c12f38d0c6ec6d8806eda63bcc6f064823eb444ea9fb5"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.333/bloodcode-0.1.333-macos_x86_64.tar.gz"
      sha256 "5f02029bf1c7e8eea57c7ff3883fae1832fc2f5bb0f2a90c80b40adc7f606176"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.333/bloodcode-0.1.333-linux_arm64.tar.gz"
      sha256 "0344820d50d0b03c3a5f33c2d9071bec338a86af151a238d5d4cce247235a0a2"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.333/bloodcode-0.1.333-linux_x86_64.tar.gz"
      sha256 "934a268461cfe77b6cb2211984b29166acc8eee532e0c943e2179e0890abbe7b"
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
