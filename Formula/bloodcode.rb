class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.126"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.126/bloodcode-0.1.126-macos_arm64.tar.gz"
      sha256 "0805c60c1514dbcc2138e5a3b1aeb07d9c82162b9f690c74ce1e7b4b7c7d62f2"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.126/bloodcode-0.1.126-macos_x86_64.tar.gz"
      sha256 "e69e4c6d9a335de7701910bed1dd3e8d3cdd68bc77c2bf211fef7c575102b951"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.126/bloodcode-0.1.126-linux_arm64.tar.gz"
      sha256 "2279d7a5a8111cea8322e6c8679fdfe4fd57a8e69e87f3c2b52c7d897d7f7cc1"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.126/bloodcode-0.1.126-linux_x86_64.tar.gz"
      sha256 "b53e4ff7dc62f4f2c4a1bb351c4a01c6cafe5c06cb9c888386a08cf8a389ac60"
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
