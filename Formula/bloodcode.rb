class Bloodcode < Formula
  desc "Blood version of the cheaphand coding agent for the terminal"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.39"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.39/bloodcode-0.1.39-macos_arm64.tar.gz"
      sha256 "0e157162831236f547d89fc73c66ad5839053f3e4345ab7c814865a50de71b80"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.39/bloodcode-0.1.39-macos_x86_64.tar.gz"
      sha256 "ddc32220c6cecf1bd02cce498b069a10e69fe5624baa4b45b001e1a8534b28f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.39/bloodcode-0.1.39-linux_arm64.tar.gz"
      sha256 "6c3a6765cc8da5a06d47db4b9c326ea4fcdaa2cdfff00d02180de43ae2722c0a"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.39/bloodcode-0.1.39-linux_x86_64.tar.gz"
      sha256 "7d8eb8ec7f2dcf80a2df0456f4eb2ded6adf971202548178f43c751471e401cb"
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
