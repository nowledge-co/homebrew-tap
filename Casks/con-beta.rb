cask "con-beta" do
  version "0.1.0-beta.253"

  arch arm: "arm64", intel: "x86_64"

  on_arm do
    sha256 "dedb2e35a5be1ffd3d411332255c2fcea60e2a7eebd64cc302df32bda3154ca3"
    url "https://github.com/nowledge-co/con-terminal/releases/download/v#{version}/con-Beta-#{version}-macos-arm64.dmg"
  end

  on_intel do
    sha256 "b48b5fd16cf1127a456c3108bfebce07b9c1cd245a877827f0cf2cf80ea0d9ba"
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
