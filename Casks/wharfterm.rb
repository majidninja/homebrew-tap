cask "wharfterm" do
  version "0.5.0"
  sha256 "d736381bdcc48dbaebedf6aa0db0ea3ba02def3ca63426d30f487751752b6e76"

  url "https://github.com/majidninja/wharfterm/releases/download/v#{version}/wharfterm-macos-universal.dmg"
  name "Wharfterm"
  desc "Terminal and remote-access client for SSH, SFTP, RDP, VNC and serial"
  homepage "https://github.com/majidninja/wharfterm"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Wharfterm.app"
  binary "#{appdir}/Wharfterm.app/Contents/MacOS/wharfterm"

  zap trash: [
    "~/Library/Application Support/wharfterm",
    "~/Library/Caches/wharfterm",
  ]

  caveats <<~EOS
    Wharfterm is not signed with an Apple developer certificate yet, so macOS
    stops it the first time. Either allow it under
      System Settings > Privacy & Security > Open Anyway
    or remove the quarantine mark:
      xattr -dr com.apple.quarantine "#{appdir}/Wharfterm.app"
  EOS
end
