class Bloodcode < Formula
  desc "Blood version of the cheaphand coding agent for the terminal"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.22"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.22/bloodcode-0.1.22-macos_arm64.tar.gz"
      sha256 "9134495db8bd1976d1ff7a805546462041d6ca6a0a7e0542bdff860bdcaf88a4"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.22/bloodcode-0.1.22-macos_x86_64.tar.gz"
      sha256 "8e6cd1e8082e7c6fd921f3e8520d19e85d90c16b7da862f0ca41a8ad1e1fc86d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.22/bloodcode-0.1.22-linux_arm64.tar.gz"
      sha256 "a900f34537c5da8f14d390f203a4718d1ef89cbde671ff92e1069396325673fd"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.22/bloodcode-0.1.22-linux_x86_64.tar.gz"
      sha256 "46e0c7479dc03fd6816171c530db3dd571579c93588af16f9d122f409f111b7b"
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
