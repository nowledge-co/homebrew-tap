cask "con-beta" do
  version "1.0.7-beta.258"

  arch arm: "arm64", intel: "x86_64"

  on_arm do
    sha256 "251552ac9c050af3971877e5eec255d8ec65aceaf522fb19c1d202f46631475a"
    url "https://github.com/nowledge-co/con-terminal/releases/download/v#{version}/con-Beta-#{version}-macos-arm64.dmg"
  end

  on_intel do
    sha256 "5af851ce39bc48a99b3b08d6af6da940bf0f9025410af60a8446af147f6bd936"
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
