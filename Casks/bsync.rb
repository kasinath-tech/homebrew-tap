cask "bsync" do
  version "1.0.7"
  sha256 "2434ae925991642350cdd807303b5a67c1ae6abeb919dbec84b104fab9717e33"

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
