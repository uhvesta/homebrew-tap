cask "workbase" do
  version "0.3.28"
  sha256 "4bdc7799eed95c50375e6bd021671a6d5dea2c0f3d86f4ccf549aa23c440f106"

  url "https://github.com/uhvesta/knowledge-base/releases/download/v#{version}/Workbase-#{version}-macos.zip"
  name "Workbase"
  desc "Notes and code reviews in one window, with GitHub Copilot beside them"
  homepage "https://github.com/uhvesta/knowledge-base/blob/main/docs/workbase.md"

  app "Workbase.app"

  # Signed ad hoc, like Knowledge Base.app: the quarantine mark comes off.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Workbase.app"]
  end

  caveats <<~EOS
    Workbase's agent is the Copilot CLI you have signed in to:
      npm install -g @github/copilot && copilot login
    Its reviews come from rb: brew install uhvesta/tap/rb
    Check both with: /Applications/Workbase.app/Contents/MacOS/workbase --check
  EOS
end
