class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.18/kb-0.3.18-aarch64-apple-darwin.tar.gz"
      sha256 "358660b2a75f53ca62588656090e3cff9291957493e96f9729a58e9dd0e3c2eb"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.18/kb-0.3.18-x86_64-apple-darwin.tar.gz"
      sha256 "62c91e000b4d4835acf92d24d82d046fb7b284eae3e8a3c916f955d2eeaa50bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.18/kb-0.3.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b37277491c0436efaa696c80d0f962930af900bb9ec8f33b2ff604c70c47ac6c"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.18/kb-0.3.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7a56cf786d92ef0861899111bd6c7575e6a08479afab9dc1ac87854a3b067067"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
