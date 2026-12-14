cask "sail" do
  version "0.9.0"
  sha256 "9276b80a47b17db9ac47849cc96ea57ebc8b2ee1452688b78fe1bb3b17ef55d6"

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
