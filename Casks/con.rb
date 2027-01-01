cask "con" do
  version "1.0.5"

  arch arm: "arm64", intel: "x86_64"

  on_arm do
    sha256 "1effbf53dff74ce71571f2cbe37ee4ef272eb39ee771bf3109177de23e1179ad"
    url "https://github.com/nowledge-co/con-terminal/releases/download/v#{version}/con-#{version}-macos-arm64.dmg"
  end

  on_intel do
    sha256 "34c099b2cf0a7d5cacdf4e14bdeb1ae7f8a1bffcf77b01469a27a134b7db2608"
    url "https://github.com/nowledge-co/con-terminal/releases/download/v#{version}/con-#{version}-macos-x86_64.dmg"
  end

  name "con"
  desc "GPU-accelerated terminal emulator with built-in AI agent"
  homepage "https://github.com/nowledge-co/con-terminal"

  livecheck do
    url "https://con-releases.nowledge.co/appcast/stable-macos-#{arch}.xml"
    strategy :sparkle do |item|
      item.url&.[](%r{/releases/download/v(\d+\.\d+\.\d+)/con-}, 1)
    end
  end

  conflicts_with cask: "con-beta"
  auto_updates true
  depends_on :macos

  app "con.app"
  binary "#{appdir}/con.app/Contents/MacOS/con-cli", target: "con-cli"

  zap trash: [
    "~/Library/Caches/co.nowledge.con",
    "~/Library/Preferences/co.nowledge.con.plist",
  ]
end
