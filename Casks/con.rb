cask "con" do
  version "1.0.6"

  arch arm: "arm64", intel: "x86_64"

  on_arm do
    sha256 "49564b53b506493d82bcb393d8cb904a75f8bf55f5f733485d92c7266433f696"
    url "https://github.com/nowledge-co/con-terminal/releases/download/v#{version}/con-#{version}-macos-arm64.dmg"
  end

  on_intel do
    sha256 "2eb15117de2125126c082cb68bfb8a07bf871b2092c0abfd1bd38c9cb8bea3a9"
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
