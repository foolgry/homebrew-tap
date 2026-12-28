cask "wake" do
  version "0.11.8"
  sha256 "6e98d1359cd9359bff9011463378134aaf8b8aff327a6bd10b74130454ef904c"

  url "https://github.com/iAmCorey/Wake/releases/download/v#{version}/Wake-#{version}-macos.zip"
  name "Wake"
  desc "Browse, search and resume your local AI coding-agent sessions"
  homepage "https://github.com/iAmCorey/Wake"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Release ships a universal binary (arm64 + x86_64); Info.plist requires 13.0.
  depends_on macos: :ventura

  app "Wake.app"

  # Bundled read-only helpers, used by MCP clients and shell scripts.
  binary "#{appdir}/Wake.app/Contents/MacOS/wake-cli"
  binary "#{appdir}/Wake.app/Contents/MacOS/wake-mcp"

  zap trash: "~/Library/Application Support/wake"

  caveats <<~EOS
    应用为 ad-hoc 签名（未公证），首次打开如被 Gatekeeper 拦截，请执行：
      xattr -dr com.apple.quarantine /Applications/Wake.app
    或在 Finder 中右键 → 打开。
  EOS
end
