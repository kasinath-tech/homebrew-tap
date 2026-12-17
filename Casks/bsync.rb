cask "bsync" do
  version "2.0.0"
  sha256 "aa37775d1cccbfe9499cdc4c943461e9ee8a28f6546c1efa4fa02a0dc3b58f95"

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
