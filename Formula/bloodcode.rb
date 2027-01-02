class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.382"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.382/bloodcode-0.1.382-macos_arm64.tar.gz"
      sha256 "594feba5376349b50db2ef0a4944c0065b0be58cdcdd08c4cfdc98004b119edf"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.382/bloodcode-0.1.382-macos_x86_64.tar.gz"
      sha256 "a83cfcc57f0ed27181d97ff4b7a0dc464f590a1e5b02583ee557bf1768a79d47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.382/bloodcode-0.1.382-linux_arm64.tar.gz"
      sha256 "65e3f07ed0bda6cde98f0737c51d04b649a67119ce1a9e0392ef20d76795e2ff"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.382/bloodcode-0.1.382-linux_x86_64.tar.gz"
      sha256 "daf0c6b542ba15363a80f40021c86b7a79c6a307ebe4c12c7e3f5ffc87c62aa2"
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
