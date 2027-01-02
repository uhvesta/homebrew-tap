class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.386"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.386/bloodcode-0.1.386-macos_arm64.tar.gz"
      sha256 "3ebfc6a78b5c8c163143af1ca6cc8660d2bedaf97fafeeee84616477a13d61e2"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.386/bloodcode-0.1.386-macos_x86_64.tar.gz"
      sha256 "834890ee84c00c5d6de838a95f30ce94fc18213d67a79b9633615cc5ffe98e27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.386/bloodcode-0.1.386-linux_arm64.tar.gz"
      sha256 "ba58541440a58c2b405b9a8211c5fa974ed9ac91e3e6a449d38887051aea4098"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.386/bloodcode-0.1.386-linux_x86_64.tar.gz"
      sha256 "866378fa8f18d61536380c6c3d21cc00b600e11bf997b33427556265494a4ba1"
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
