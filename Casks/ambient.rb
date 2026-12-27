cask "ambient" do
  version "0.11.0"
  sha256 "8eef90572ae0e0c785a8dcbf6f55075791b15a68cde37adfeb8f5269e08129cb"

  # The GitHub release's own disk image, the same file yaml.cafe serves.
  url "https://github.com/viveky259259/ambient/releases/download/v#{version}/Ambient-#{version}.dmg",
      verified: "github.com/viveky259259/ambient/"
  name "Ambient"
  desc "Notch island, notifications and Dock glow for coding agents"
  homepage "https://yaml.cafe/"

  livecheck do
    url "https://github.com/viveky259259/ambient"
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Ambient.app"
  binary "#{appdir}/Ambient.app/Contents/Helpers/ambient"

  uninstall quit: "com.viveky259259.Ambient"

  zap trash: [
    "~/.ambient",
    "~/Library/Caches/com.viveky259259.Ambient",
    "~/Library/HTTPStorages/com.viveky259259.Ambient",
    "~/Library/Preferences/com.viveky259259.Ambient.plist",
  ]

  caveats <<~EOS
    Open Ambient and click Connect All, or run `ambient install`, to connect your agents.
    Before `brew uninstall --zap ambient`, run `ambient uninstall` to take Ambient's hooks
    out of your agents' settings.
  EOS
end
