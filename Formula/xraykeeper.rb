class Xraykeeper < Formula
  desc "Manage your own Xray servers over SSH, without a web panel"
  homepage "https://agentram.github.io/xraykeeper/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/agentram/xraykeeper/releases/download/2.4.0/xraykeeper-macos-arm64.tar.gz"
      sha256 "85793da55a99f1cd1489681caafe9ba497aa69274196925b891293324d596fc3"
    end
    on_intel do
      url "https://github.com/agentram/xraykeeper/releases/download/2.4.0/xraykeeper-macos-amd64.tar.gz"
      sha256 "2440ac27773319b18c9f2c96428f445e556d3effa68fd11046444e584ed33b06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentram/xraykeeper/releases/download/2.4.0/xraykeeper-linux-arm64.tar.gz"
      sha256 "5814edea2458e6ad718af12fdef61ab53248eb0ce9b7635c9a3ff363148b1f5e"
    end
    on_intel do
      url "https://github.com/agentram/xraykeeper/releases/download/2.4.0/xraykeeper-linux-amd64.tar.gz"
      sha256 "7173a6a00efcc89eb9aae2e76e9af85c12f643f597e09bdd5e75661344d08434"
    end
  end

  def install
    bin.install "xraykeeper"
    prefix.install "NOTICE", "THIRD_PARTY_NOTICES.txt"
    generate_completions_from_executable(bin/"xraykeeper", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xraykeeper version")
  end
end
