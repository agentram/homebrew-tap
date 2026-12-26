class Xraykeeper < Formula
  desc "Manage your own Xray servers over SSH, without a web panel"
  homepage "https://agentram.github.io/xraykeeper/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/agentram/xraykeeper/releases/download/2.2.0/xraykeeper-macos-arm64.tar.gz"
      sha256 "8ff4b4e91690c32d315613e04beec4789cd222f86cb2c4c6c0cc6b1da87e858e"
    end
    on_intel do
      url "https://github.com/agentram/xraykeeper/releases/download/2.2.0/xraykeeper-macos-amd64.tar.gz"
      sha256 "3d8446e422b1b60c11fe13bdd0b371e482af5fa7795c9226cf45426a954133d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentram/xraykeeper/releases/download/2.2.0/xraykeeper-linux-arm64.tar.gz"
      sha256 "d1754315d5513f96959815001db5bced6b92e473399b426bcd89e5f57fc63085"
    end
    on_intel do
      url "https://github.com/agentram/xraykeeper/releases/download/2.2.0/xraykeeper-linux-amd64.tar.gz"
      sha256 "74e8e19413087545922dcdcccfee40b10360e04b8014b8f8ed68afd5347d0c75"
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
