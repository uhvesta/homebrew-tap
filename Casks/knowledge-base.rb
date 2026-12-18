cask "knowledge-base" do
  version "0.3.20"
  sha256 "3c0a852e713b18b4dfd80ef935ef7a6887d81af7a3e9928d4e4e3da0709c15b2"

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
