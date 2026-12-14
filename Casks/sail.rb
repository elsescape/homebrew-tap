cask "sail" do
  version "0.11.0"
  sha256 "b2e3d1b6a56d19a88a1560d3a4a4b2e2fb13baddd82cbb766db525c7335f8e8d"

  url "https://github.com/elsescape/sail/releases/download/v#{version}/Sail-#{version}.dmg"
  name "Sail"
  desc "Multi-tab viewer for Kubernetes clusters"
  homepage "https://github.com/elsescape/sail"

  # Sail installs its own updates; Homebrew leaves it to that.
  auto_updates true
  depends_on macos: :monterey

  app "Sail.app"

  uninstall quit: "com.elsescape.sail"

  zap trash: [
    "~/Library/Application Support/Sail",
    "~/Library/Preferences/com.elsescape.sail.plist",
    "~/Library/Saved Application State/com.elsescape.sail.savedState",
  ]
end
