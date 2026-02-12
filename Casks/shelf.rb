cask "shelf" do
  version "1.0.0"
  sha256 "PLACEHOLDER"

  url "https://github.com/f/shelf/releases/download/v#{version}/Shelf.dmg"
  name "Shelf"
  desc "Your macOS dock, powered up. Floating shelves for apps, links, and snippets."
  homepage "https://github.com/f/shelf"

  depends_on macos: ">= :sequoia"

  app "Shelf.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Shelf.app"]
  end

  zap trash: [
    "~/Library/Preferences/dev.fka.Shelf.plist",
    "~/Library/Saved Application State/dev.fka.Shelf.savedState",
    "~/Library/Application Support/Shelf",
  ]
end
