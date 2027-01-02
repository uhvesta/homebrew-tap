class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.380"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.380/bloodcode-0.1.380-macos_arm64.tar.gz"
      sha256 "6ff387c832c84165f12f513fa9500436a919dff3578066cdd2a6987d90c799b2"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.380/bloodcode-0.1.380-macos_x86_64.tar.gz"
      sha256 "4c40129d875e5bc5d81e25c0f7d546c5b637d7c92fc28a845b258c9d9abbe3cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.380/bloodcode-0.1.380-linux_arm64.tar.gz"
      sha256 "2fc53360812364c3d61a004435cfc3b3d3ba84fba606651e2d940ef53fae94e8"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.380/bloodcode-0.1.380-linux_x86_64.tar.gz"
      sha256 "430261467537c2dc0102e42aa0ad02875edbb657b6479ed8aa5ee0544db351fc"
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
