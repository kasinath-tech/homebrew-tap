cask "bsync" do
  version "1.0.9"
  sha256 "ad959d46580004bd4e2d5e94abbe8a69d35ad7d491ea181ad934ec56c046120a"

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
