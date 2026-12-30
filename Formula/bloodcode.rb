class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.326"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.326/bloodcode-0.1.326-macos_arm64.tar.gz"
      sha256 "753a93f93e03e42e59d94a7603515ee542426ce9f7c093fddb9e8d77fe53ab1c"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.326/bloodcode-0.1.326-macos_x86_64.tar.gz"
      sha256 "c1e86446693f6ea79be5614da18bec825e3ce05b387f3aaafb861641e616a457"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.326/bloodcode-0.1.326-linux_arm64.tar.gz"
      sha256 "1f83f95987ff89a632c2ecf42996373e22bc3461116c4504dd9134d8039c0ed6"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.326/bloodcode-0.1.326-linux_x86_64.tar.gz"
      sha256 "8c917b0de2edf8e8c578bbf6293257b8682a6e79808ca86093699188a00f1b8d"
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
