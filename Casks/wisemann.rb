cask "wisemann" do
  version "0.1.0"
  sha256 "9e8979f2ee896c8cbff225a76dd889d85d0e5baf3a7c1f3b1bd2c0887f3b4c69"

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
