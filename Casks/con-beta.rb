cask "con-beta" do
  version "0.1.0-beta.257"

  arch arm: "arm64", intel: "x86_64"

  on_arm do
    sha256 "4c3393b2e7afa982f8cdc1c52f61c5a86ca8da76ba67df2373a2d097fb5138a7"
    url "https://github.com/nowledge-co/con-terminal/releases/download/v#{version}/con-Beta-#{version}-macos-arm64.dmg"
  end

  on_intel do
    sha256 "12b75fb6eb47d89021b16138d658bef6054ced8f76b9ac03961da2615271f82c"
    url "https://github.com/nowledge-co/con-terminal/releases/download/v#{version}/con-Beta-#{version}-macos-x86_64.dmg"
  end

  name "con Beta"
  desc "GPU-accelerated terminal emulator with built-in AI agent"
  homepage "https://github.com/nowledge-co/con-terminal"

  livecheck do
    url "https://con-releases.nowledge.co/appcast/beta-macos-#{arch}.xml"
    strategy :sparkle do |item|
      item.url&.[](%r{/releases/download/v(\d+\.\d+\.\d+-beta\.\d+)/con-Beta-}, 1)
    end
  end

  conflicts_with cask: "con"
  auto_updates true
  depends_on :macos

  app "con Beta.app"
  binary "#{appdir}/con Beta.app/Contents/MacOS/con-cli", target: "con-cli"

  zap trash: [
    "~/Library/Caches/co.nowledge.con.beta",
    "~/Library/Preferences/co.nowledge.con.beta.plist",
  ]
end
