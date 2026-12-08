cask "wisemann" do
  version "0.2.2"
  sha256 "578b3048b79784b59110c7803b6f92a8924771050f99bbffa4b3516c07a584f0"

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
