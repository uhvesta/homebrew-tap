class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.331"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.331/bloodcode-0.1.331-macos_arm64.tar.gz"
      sha256 "f63d47097d6d81befbc3462727c348144221f4074ec8461ac16c2e9efe020c40"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.331/bloodcode-0.1.331-macos_x86_64.tar.gz"
      sha256 "e89648fd6c6635c5cda623e4ebc2d670ce5fda2321dfe42e930d450ead6d09b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.331/bloodcode-0.1.331-linux_arm64.tar.gz"
      sha256 "8e32ceb1fe40c466aa5c84cb3ea9b59072ce672863c58bd540af5b8064614665"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.331/bloodcode-0.1.331-linux_x86_64.tar.gz"
      sha256 "ea0630a4d4c69674ff2b0ef1fd58a50852b19256a1a0e04f6ea73fdbd357374c"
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
