cask "con-beta" do
  version "0.1.0-beta.254"

  arch arm: "arm64", intel: "x86_64"

  on_arm do
    sha256 "09256ba0423ddc573e1602e83352904ebd20abbc31d6a602803552c013eab35a"
    url "https://github.com/nowledge-co/con-terminal/releases/download/v#{version}/con-Beta-#{version}-macos-arm64.dmg"
  end

  on_intel do
    sha256 "088e5339d73ba226f5ef7bda14f52f1e977dcaaaa98410fb23f8d9c91d50a12a"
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
