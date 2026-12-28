class Joltrin < Formula
  desc "Blocks an AI agent's risky step until the steps before it are recorded"
  homepage "https://joltrinhq.com"
  version "5.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.21.0/sop-mcp-server-darwin-arm64"
      sha256 "48bf5cb64270c4e1b9b45eb5a875ec39e8177479c51357d2f9427a7ce9ac766b"
    end
    on_intel do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.21.0/sop-mcp-server-darwin-amd64"
      sha256 "307b9a1511cf6bf8bf156f300e591385ebfe2b2b276a1749f2c72610bb9c2093"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.21.0/sop-mcp-server-linux-arm64"
      sha256 "2ec65f9a874e0b698f3af02d5851957b0c5a3dd1a8afe86bd4c062db4d86b442"
    end
    on_intel do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.21.0/sop-mcp-server-linux-amd64"
      sha256 "505a25bba3c0b02e5c6317a6a0ee0dd31494e52a5ca4d4ff06a8d64d44435c34"
    end
  end

  def install
    bin.install Dir["sop-mcp-server-*"].first => "sop-mcp-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sop-mcp-server --version")
  end
end
