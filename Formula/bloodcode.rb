class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.378"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.378/bloodcode-0.1.378-macos_arm64.tar.gz"
      sha256 "d65cf0151f2b4ed769871e1abf562232e968799248f9c961029da8a04a97b1df"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.378/bloodcode-0.1.378-macos_x86_64.tar.gz"
      sha256 "2f225bd68c7acebf575cb3e746a57cf026a906a9ac7c1bf2d635ac7da28adbb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.378/bloodcode-0.1.378-linux_arm64.tar.gz"
      sha256 "c7e131dec58b18d7034586520ccbadad5d8cb52490daba9a0dbe11dbafb881ce"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.378/bloodcode-0.1.378-linux_x86_64.tar.gz"
      sha256 "38d856edb2cfe8dd985f00d212c440ade09403d83c39267d4d8847e728223d03"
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
