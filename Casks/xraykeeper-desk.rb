cask "xraykeeper-desk" do
  arch arm: "arm64", intel: "amd64"

  version "0.17.0"
  sha256 arm:   "ef79835412573754b39e7beb7fcb9f47a8c36b4c02a0cc2d05b7a55154c4e4fe",
         intel: "b9c734439a6cfea179810c204a087e3e9ab8453419cdc0cce92340aa949edb90"

  url "https://github.com/agentram/xraykeeper-desk/releases/download/#{version}/xraykeeper-desk-macos-#{arch}.tar.gz"
  name "XrayKeeper Desk"
  desc "Console for your own Xray servers"
  homepage "https://github.com/agentram/xraykeeper-desk"

  depends_on macos: :ventura

  app "XrayKeeper Desk.app"

  caveats <<~EOS
    The app is not notarized by Apple, so macOS blocks its first start.
    Open System Settings > Privacy & Security and select "Open Anyway".

    Your servers, users and keys stay in ~/.xraykeeper when you uninstall the app.
  EOS
end
