cask "con" do
  version "1.0.4"

  arch arm: "arm64", intel: "x86_64"

  on_arm do
    sha256 "51e981566e522eb50e7285b00922209619e7d9493308583f66643e544ae519d1"
    url "https://github.com/nowledge-co/con-terminal/releases/download/v#{version}/con-#{version}-macos-arm64.dmg"
  end

  on_intel do
    sha256 "e3caaf18b7127676c78ceacd1f5071a6ee64b473f136712d20cb8ff2b0e5fe24"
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
