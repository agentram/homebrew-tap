cask "xraykeeper-desk" do
  arch arm: "arm64", intel: "amd64"

  version "0.15.0"
  sha256 arm:   "14dd221f67680a0f5a1c9cfedccb2202e9ebad59a7e11739231eab859f0e8597",
         intel: "32c19dc2d5174ef4f284877af1136013ed0e02d0d9a40fa1d28c4e30ecd5347b"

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
