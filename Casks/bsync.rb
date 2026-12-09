cask "bsync" do
  version "1.0.5"
  sha256 "2529b162ed7d9ff297a2cad0a5fc4246d33cbe99689128802f81a7b67684ccb1"

  url "https://github.com/kasinath-tech/BSync/releases/download/v#{version}/BSync-macOS.dmg"
  name "BSync"
  desc "Pure-black BLE notification and call bridge between Android and macOS"
  homepage "https://github.com/kasinath-tech/BSync"

  app "BSync.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/BSync.app"]
  end
end
