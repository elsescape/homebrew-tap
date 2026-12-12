cask "sail" do
  version "0.8.0"
  sha256 "c963b5d68ac1704ea23afafa2b055d526c9bd956915693d08753c928a6ba73a7"

  url "https://github.com/elsescape/sail/releases/download/v#{version}/Sail-#{version}.dmg"
  name "Sail"
  desc "Multi-tab viewer for Kubernetes clusters"
  homepage "https://github.com/elsescape/sail"

  depends_on macos: :monterey

  app "Sail.app"

  uninstall quit: "com.elsescape.sail"

  zap trash: [
    "~/Library/Application Support/Sail",
    "~/Library/Preferences/com.elsescape.sail.plist",
    "~/Library/Saved Application State/com.elsescape.sail.savedState",
  ]
end
