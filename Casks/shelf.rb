cask "shelf" do
  version "1.0.2"
  sha256 "535db2c88a2d43ca3694b17b90d9bda79ee94df3b2688697bf7ced0f803d3a54"

  url "https://github.com/f/shelf/releases/download/v1.0.2/Shelf.dmg"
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
