cask "xraykeeper-desk" do
  arch arm: "arm64", intel: "amd64"

  version "0.18.0"
  sha256 arm:   "b13a0b49ab5939874b607eea07f90949a116e088aa17082d228f510947177a66",
         intel: "bba5eb5b6c93ae9b3907ed076b5db3ab52eec4fea4ce08fa66f708efa20a3c61"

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
