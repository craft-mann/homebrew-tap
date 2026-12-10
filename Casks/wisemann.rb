cask "wisemann" do
  version "0.2.3"
  sha256 "fac061ab8df28fe6a6facee1206aee8d79ab95990cd2b52ff04d5a061d4efd2c"

  url "https://github.com/craft-mann/wisemann/releases/download/v#{version}/WiseMann-#{version}-arm64.dmg"
  name "WiseMann"
  desc "Ask your documents and get cited answers, offline, with local AI models"
  homepage "https://github.com/craft-mann/wisemann"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Apple Silicon only (the answer models run on the Metal GPU).
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "WiseMann.app"
  # The command line: `wisemann` (`wisemann mcp` starts the MCP server for AI assistants).
  binary "#{appdir}/WiseMann.app/Contents/MacOS/wisemann"

  # The index, history, settings and downloaded AI models. Your own documents are only ever read, never touched.
  zap trash: [
    "~/Library/Application Support/app.craftmann.wisemann",
    "~/Library/Caches/app.craftmann.wisemann",
    "~/Library/LaunchAgents/WiseMann.plist",
    "~/Library/Preferences/app.craftmann.wisemann.plist",
    "~/Library/Saved Application State/app.craftmann.wisemann.savedState",
    "~/Library/WebKit/app.craftmann.wisemann",
  ]
end
