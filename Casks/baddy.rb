# Homebrew cask for baddy (https://github.com/batuhanbaybas/baddy).
# After each baddy release: set `version` and `sha256` (shasum -a 256 of the .dmg attached to the release).
cask "baddy" do
  version "0.5.1"
  sha256 "e354920e96f9c67b41438e9889611a59322e07bf12b8bd2693e877d9d8486fba"

  url "https://github.com/batuhanbaybas/baddy/releases/download/v#{version}/baddy_#{version}_universal.dmg"
  name "baddy"
  desc "Review AI-agent-written code line by line"
  homepage "https://github.com/batuhanbaybas/baddy"

  depends_on macos: :monterey

  app "baddy.app"

  # The app is not notarized yet: remove the quarantine flag so macOS does not call it damaged.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/baddy.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.batuhan.baddy",
    "~/Library/Caches/com.batuhan.baddy",
    "~/Library/WebKit/com.batuhan.baddy",
  ]
end
