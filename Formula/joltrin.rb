class Joltrin < Formula
  desc "MCP server that blocks an AI agent's risky step until the steps before it are recorded"
  homepage "https://joltrinhq.com"
  version "5.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.12.1/sop-mcp-server-darwin-arm64"
      sha256 "fb3be641acd3b0c973b56fb662a66988e7cd9911c773b1af7d0e765e4cd82221"
    end
    on_intel do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.12.1/sop-mcp-server-darwin-amd64"
      sha256 "236a6425eecb158b87c5bff226ee3817247542a562f6f217e1dd1f950c98a2c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.12.1/sop-mcp-server-linux-arm64"
      sha256 "7f6f38187c8a2786001b2244c87a1e59c0af2b62b195af20619e3310248730a0"
    end
    on_intel do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.12.1/sop-mcp-server-linux-amd64"
      sha256 "6fd7647914eafaa70a8b89f0589cfe6e8019f17b0e559418c917a0e69bfd8f89"
    end
  end

  def install
    bin.install Dir["sop-mcp-server-*"].first => "sop-mcp-server"
  end

  test do
    assert_predicate bin/"sop-mcp-server", :executable?
  end
end
