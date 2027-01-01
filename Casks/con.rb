cask "con" do
  version "1.0.2"

  arch arm: "arm64", intel: "x86_64"

  on_arm do
    sha256 "ced5fc8baeb675966942485dd0cfd35fba0928a15e1efd615f33f00717810602"
    url "https://github.com/nowledge-co/con-terminal/releases/download/v#{version}/con-#{version}-macos-arm64.dmg"
  end

  on_intel do
    sha256 "2734c629a4c90e526517d63334e8409d87a0b9f653514846b4dc4cd8089652b0"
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
