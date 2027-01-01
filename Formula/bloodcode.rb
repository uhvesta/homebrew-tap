class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.353"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.353/bloodcode-0.1.353-macos_arm64.tar.gz"
      sha256 "3b0994b1f48c319408880edae233986d86ee44976f0592ee9195e78185479ddc"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.353/bloodcode-0.1.353-macos_x86_64.tar.gz"
      sha256 "e31969de7da9d18adad16e5717d0037e69d9751c92bf821c97c14377f6594e2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.353/bloodcode-0.1.353-linux_arm64.tar.gz"
      sha256 "b618da3b478ba84e4955f9dc602748f2e13a9df988c4290ccf52c301567fabcc"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.353/bloodcode-0.1.353-linux_x86_64.tar.gz"
      sha256 "c22324fff4bfcabc895f607470ea402901a4b38ddfafa7455085ff6f554262ee"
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
