cask "con-beta" do
  version "0.1.0-beta.255"

  arch arm: "arm64", intel: "x86_64"

  on_arm do
    sha256 "676a4ab1448bbea9cb0e5aaed1ada980c9f998a945b70a8a2cca3a57ffc077c3"
    url "https://github.com/nowledge-co/con-terminal/releases/download/v#{version}/con-Beta-#{version}-macos-arm64.dmg"
  end

  on_intel do
    sha256 "b7982f69013675ad90b2580c14f53ed05ded72489e8d7674685ea8743cd706a4"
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
