class Xraykeeper < Formula
  desc "Manage your own Xray servers over SSH, without a web panel"
  homepage "https://agentram.github.io/xraykeeper/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/agentram/xraykeeper/releases/download/2.6.0/xraykeeper-macos-arm64.tar.gz"
      sha256 "75f113649da7b9cf4b8621fbbeb24d9ddf8bc1639a31d2bcb0b973ad0b07c085"
    end
    on_intel do
      url "https://github.com/agentram/xraykeeper/releases/download/2.6.0/xraykeeper-macos-amd64.tar.gz"
      sha256 "9440738cba8b927a170bf430b3468e7b13351400deef36dd3fd8fc2ba299fe80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentram/xraykeeper/releases/download/2.6.0/xraykeeper-linux-arm64.tar.gz"
      sha256 "a32c95961793e71db449249723de8cce94511423695d5a9051093d80e48a5807"
    end
    on_intel do
      url "https://github.com/agentram/xraykeeper/releases/download/2.6.0/xraykeeper-linux-amd64.tar.gz"
      sha256 "4a63bb73b7d2326354d12d3abc3efce2c8898490f6723a86100995c572692017"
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
