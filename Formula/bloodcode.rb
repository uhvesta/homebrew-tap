class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.379"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.379/bloodcode-0.1.379-macos_arm64.tar.gz"
      sha256 "4fd1ec4da6544ccdbcee0632dfb3740d0993c0fe7c00461d77f7d980adc5dd7f"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.379/bloodcode-0.1.379-macos_x86_64.tar.gz"
      sha256 "e2b4884e761f1f5783ceea7985180d927da50ffeb07f7ef47e052afdbff2de98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.379/bloodcode-0.1.379-linux_arm64.tar.gz"
      sha256 "1a6d3b530749d6fbeb6b017a2c5f0b175721296232c375f17c21934aeeac722b"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.379/bloodcode-0.1.379-linux_x86_64.tar.gz"
      sha256 "5285630badd0f1f878ce0a32c11c6ba154f0ec34da3880605bae01ed469df5a7"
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
