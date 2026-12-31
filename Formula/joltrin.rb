class Joltrin < Formula
  desc "Blocks an AI agent's risky step until the steps before it are recorded"
  homepage "https://joltrinhq.com"
  version "5.21.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.21.2/sop-mcp-server-darwin-arm64"
      sha256 "26160ed007687939ce62c5d8174783e03b46084d1a1af3c918380f6b11dd5923"
    end
    on_intel do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.21.2/sop-mcp-server-darwin-amd64"
      sha256 "77b0990832513d00f219f9d9d06e4146ea794c645d07f14f04196e9fc5a6f381"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.21.2/sop-mcp-server-linux-arm64"
      sha256 "85e3f5cd2a50f3d6bd97a1fcba1758fb7b9bc77cc0c42f9fb9b723cdbd3d9da3"
    end
    on_intel do
      url "https://github.com/SharedCode/joltrin/releases/download/v5.21.2/sop-mcp-server-linux-amd64"
      sha256 "97e9b89953fec0046c5050102ea33abf814d49302f80da2552db3cb0e06c7ba3"
    end
  end

  def install
    bin.install Dir["sop-mcp-server-*"].first => "sop-mcp-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sop-mcp-server --version")
  end
end
