class Bloodcode < Formula
  desc "Blood version of the cheaphand coding agent for the terminal"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.36"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.36/bloodcode-0.1.36-macos_arm64.tar.gz"
      sha256 "3e3c01d37f97e8a375559f85cfa34ac430e7b7f2751799c18366f34b114e3b5c"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.36/bloodcode-0.1.36-macos_x86_64.tar.gz"
      sha256 "60831405c148507a35527b77a14faa3616a3fe3a2625797f16983795abad3265"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.36/bloodcode-0.1.36-linux_arm64.tar.gz"
      sha256 "67d50f2356c9dcdcabbedd012c5003d1adf088909f0757a5e6c19f593801a713"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.36/bloodcode-0.1.36-linux_x86_64.tar.gz"
      sha256 "85e1a907ea1bf91263f85d3a427a4eabe70e38891dd1856813e6a194d4cc87ff"
    end
  end

  def install
    bin.install "bloodcode"
    prefix.install "LICENSE-APACHE.txt", "LICENSES-OF-BLOOD.txt", "THIRD-PARTY-NOTICES.md"
    generate_completions_from_executable(bin/"bloodcode", "completions")
  end

  def caveats
    <<~EOS
      It keeps what it has in ~/.bloodcode, beside the Rust app's ~/.cheaphand. If you have that one,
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
