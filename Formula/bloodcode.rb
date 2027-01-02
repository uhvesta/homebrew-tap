class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.381"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.381/bloodcode-0.1.381-macos_arm64.tar.gz"
      sha256 "d76c6db4ccbbbda3d41d7348f23d7dbd6ea6a4ae08ce817730133e8cdb9534e5"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.381/bloodcode-0.1.381-macos_x86_64.tar.gz"
      sha256 "8008a69cacc9e2404b105e1ede81e91fa74dbb9cdaf05ef47567b994c21bd9c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.381/bloodcode-0.1.381-linux_arm64.tar.gz"
      sha256 "21d7dcef7f533fa49760be88d7e9a1af68435d5b84a2ed16c5c676e23a24c428"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.381/bloodcode-0.1.381-linux_x86_64.tar.gz"
      sha256 "62f4ec415298da58dd8f1847568b29dc5be135363d7428e6e70345914f2552aa"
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
