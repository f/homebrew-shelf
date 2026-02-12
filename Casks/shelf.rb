cask "shelf" do
  version "1.0.0"
  sha256 "7708d2d2ea27fde3a6590c520e224b06bfd03f66e49c0a251e117742efee61f2"

  url "https://github.com/f/shelf/releases/download/v1.0.0/Shelf.dmg"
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
