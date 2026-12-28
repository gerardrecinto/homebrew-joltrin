class Joltrin < Formula
  desc "Blocks an AI agent's risky step until the steps before it are recorded"
  homepage "https://joltrinhq.com"
  version "5.21.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.21.1/sop-mcp-server-darwin-arm64"
      sha256 "a0e5a1747c4944dde9244d362e2a0e97a3aba30aac6884acf6dbe0e016080ff4"
    end
    on_intel do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.21.1/sop-mcp-server-darwin-amd64"
      sha256 "776ecb9f7944f6fad2aef8a1cec1c5d93433c9d6e03bcb16861d7489a3161ad1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.21.1/sop-mcp-server-linux-arm64"
      sha256 "f6bc6cfd437579eccd795e29757cf391c82f61541b65ac488ce9d0b5af1cf2d6"
    end
    on_intel do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.21.1/sop-mcp-server-linux-amd64"
      sha256 "b0f6dbff2680137a9626401908c264c7150e0e1757e114dc5b51322b9e4c2f87"
    end
  end

  def install
    bin.install Dir["sop-mcp-server-*"].first => "sop-mcp-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sop-mcp-server --version")
  end
end
