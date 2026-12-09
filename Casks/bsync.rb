cask "bsync" do
  version "1.0.0"
  sha256 :no_check

  url "https://github.com/kasinath-tech/BSync/releases/download/v#{version}/BSync-macOS.dmg"
  name "BSync"
  desc "Pure-black BLE notification and call bridge between Android and macOS"
  homepage "https://github.com/kasinath-tech/BSync"

  app "BSync.app"

  postflight_steps do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/BSync.app"]
  end
end
