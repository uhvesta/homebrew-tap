class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.334"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.334/bloodcode-0.1.334-macos_arm64.tar.gz"
      sha256 "124a15ec4d6a53c111aaf372a4d8d9c82efda88771cd1fa72e2f013e46beecfd"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.334/bloodcode-0.1.334-macos_x86_64.tar.gz"
      sha256 "6c8a8c7d526b980e8867582b99fbbe7094d0733cc80642352102086eb4b83bfe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.334/bloodcode-0.1.334-linux_arm64.tar.gz"
      sha256 "b0cd831bf0eb6a8aec6fdc7e8ef14cb5193e1679d3ef7fb68c0e401407f9e2fe"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.334/bloodcode-0.1.334-linux_x86_64.tar.gz"
      sha256 "418f7baa60db12eda2782e30accc6d9c39d4663b65113e859836fef245f491b0"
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
