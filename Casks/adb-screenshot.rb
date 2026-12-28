cask "adb-screenshot" do
  version "1.4.0"
  sha256 "6adeec995bb1fe786fce34e9a76c3e503e66f287d2dbeca93db1f9639d932bb8"

  url "https://github.com/danilinus/adb-screenshot/releases/download/v#{version}/ADB-Screenshot.dmg"
  name "ADB Screenshot"
  desc "Copy Android device screenshots to the clipboard"
  homepage "https://github.com/danilinus/adb-screenshot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "ADB Screenshot.app"

  # `launchctl:` and `quit:` also run on upgrade: the first would turn off Launch at login,
  # the second reopens the app, which takes a screenshot. `signal:` runs on uninstall only.
  uninstall signal: ["TERM", "io.github.danilinus.adb-screenshot"]

  zap trash: [
    "~/Library/LaunchAgents/io.github.danilinus.adb-screenshot.plist",
    "~/Library/Preferences/io.github.danilinus.adb-screenshot.plist",
  ]

  caveats <<~EOS
    #{token} is not notarized by Apple. On first launch macOS will block it:
    open System Settings > Privacy & Security and click Open Anyway.

    adb is required. If you do not have Android Studio:
      brew install --cask android-platform-tools
  EOS
end
