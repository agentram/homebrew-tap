class Xraykeeper < Formula
  desc "Manage your own Xray servers over SSH, without a web panel"
  homepage "https://agentram.github.io/xraykeeper/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/agentram/xraykeeper/releases/download/2.3.0/xraykeeper-macos-arm64.tar.gz"
      sha256 "5abda57137e99afa0947d8db25fce787cf14f8b1e6250edb64e47a41bcf42131"
    end
    on_intel do
      url "https://github.com/agentram/xraykeeper/releases/download/2.3.0/xraykeeper-macos-amd64.tar.gz"
      sha256 "de96ebfbe43e73d94ea99be900776b9f15759bf0e651eca57cb28ccd89c25183"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentram/xraykeeper/releases/download/2.3.0/xraykeeper-linux-arm64.tar.gz"
      sha256 "321212ae35fe7cfe50eaae437831953aa8910a9f22d3af7269a0745d37e89156"
    end
    on_intel do
      url "https://github.com/agentram/xraykeeper/releases/download/2.3.0/xraykeeper-linux-amd64.tar.gz"
      sha256 "2173570df86aacb7bf80f54b29b1fa0fac5149a6c806a904f4c589595d9627b9"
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
