class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.267"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.267/bloodcode-0.1.267-macos_arm64.tar.gz"
      sha256 "cdac24a1455a284db193475ee0284e09233e783075a83e0e9e639c31f086371d"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.267/bloodcode-0.1.267-macos_x86_64.tar.gz"
      sha256 "c222700f884cfae5806bb5774bd1fd4ad11b764746733a434d63cfce0183ae0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.267/bloodcode-0.1.267-linux_arm64.tar.gz"
      sha256 "206b418a5352e573a332b8f7ec5ac8de9accb30575c3926ffe479a3612f21e33"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.267/bloodcode-0.1.267-linux_x86_64.tar.gz"
      sha256 "f74f15b9ac8a12320bfe2af4a4936e343689ad9f6c315d960669c3ec8a6e3a05"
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
