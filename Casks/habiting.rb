cask "habiting" do
  version "0.1.0"
  sha256 "5879a5620ea704ecfa6496b6c11d13d3ceeb5fa300e07089b2008e5a05ee05a9"

  url "https://github.com/srihas115/habiting/releases/download/v#{version}/HabitingMac.zip"
  name "habiting"
  desc "Calm daily habit and quit tracker"
  homepage "https://github.com/srihas115/habiting"

  depends_on macos: ">= :sonoma"

  app "HabitingMac.app"

  zap trash: [
    "~/Library/Preferences/app.habiting.macos.plist",
  ]

  caveats <<~EOS
    HabitingMac is currently ad-hoc signed (not yet notarized with an Apple Developer ID).
    Before launching it for the first time, clear the macOS quarantine flag:

      xattr -dr com.apple.quarantine /Applications/HabitingMac.app

    By default, the app connects to the habiting dev preview server; you can change
    the Server URL anytime in Settings → Data & Server.
  EOS
end
