cask "con" do
  version "1.0.0"

  arch arm: "arm64", intel: "x86_64"

  on_arm do
    sha256 "4e6faf1bcc024fba073cddbdd916c314b7167db9fc3388980fd4df58e5bd030e"
    url "https://github.com/nowledge-co/con-terminal/releases/download/v#{version}/con-#{version}-macos-arm64.dmg"
  end

  on_intel do
    sha256 "54c9568f3d315f9e7fd9db1ad3572d4557835411c4395af0f20740dbc3c2bc7c"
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
