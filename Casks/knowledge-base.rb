cask "knowledge-base" do
  version "0.3.44"
  sha256 "85f8e9ca506bdf4be7a6f2731f21cf428881d7b7ee677d7527a36e722b69c625"

  url "https://github.com/uhvesta/knowledge-base/releases/download/v#{version}/Knowledge-Base-#{version}-macos.zip"
  name "Knowledge Base"
  desc "Desktop app for a structured markdown knowledge base"
  homepage "https://github.com/uhvesta/knowledge-base"

  app "Knowledge Base.app"

  # The app is signed ad hoc, not with a developer ID, so macOS would refuse
  # to open it from a download until the quarantine mark comes off.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Knowledge Base.app"]
  end
end
