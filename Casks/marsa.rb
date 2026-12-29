cask "marsa" do
  version "0.4.4"
  sha256 "91416dd606e865bbba57808f18317991b5813e34660246f439a66e03ea808810"

  url "https://github.com/majidninja/marsa/releases/download/v#{version}/marsa-macos-universal.dmg"
  name "Marsa"
  desc "Terminal and remote-access client for SSH, SFTP, RDP, VNC and serial"
  homepage "https://github.com/majidninja/marsa"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Marsa.app"
  binary "#{appdir}/Marsa.app/Contents/MacOS/marsa"

  zap trash: [
    "~/Library/Application Support/marsa",
    "~/Library/Caches/marsa",
  ]

  caveats <<~EOS
    Marsa is not signed with an Apple developer certificate yet, so macOS
    stops it the first time. Either allow it under
      System Settings > Privacy & Security > Open Anyway
    or remove the quarantine mark:
      xattr -dr com.apple.quarantine "#{appdir}/Marsa.app"
  EOS
end
