class NarsilMcp < Formula
  desc "Blazingly fast MCP server for code intelligence"
  homepage "https://github.com/postrv/narsil-mcp"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/postrv/narsil-mcp/releases/download/v1.9.0/narsil-mcp-v1.9.0-macos-x86_64.tar.gz"
      sha256 "5e69168b2877a922b5591bd8c02d041b03c2ca2e7aceb1ea3d4eb92563482f00"
    elsif Hardware::CPU.arm?
      url "https://github.com/postrv/narsil-mcp/releases/download/v1.9.0/narsil-mcp-v1.9.0-macos-aarch64.tar.gz"
      sha256 "795458714bc377893add8e7377b04b65b6e416fb3c420990dccb4f1ba368cfa5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/postrv/narsil-mcp/releases/download/v1.9.0/narsil-mcp-v1.9.0-linux-x86_64.tar.gz"
      sha256 "6f4a82cf50e57eaa422a166f6acdb96f05c4c3cc40a8965deb4b2eb30bc91aeb"
    elsif Hardware::CPU.arm?
      url "https://github.com/postrv/narsil-mcp/releases/download/v1.9.0/narsil-mcp-v1.9.0-linux-aarch64.tar.gz"
      sha256 "b9e1ef0d92be294095f2a4d41cd5eed45fe6e95ce52d87912e0e572557c7d60e"
    end
  end

  def install
    bin.install "narsil-mcp"
  end

  def caveats
    <<~EOS
      To use narsil-mcp with AI assistants:

      Claude Desktop:
        Add to ~/Library/Application Support/Claude/claude_desktop_config.json:
        {
          "mcpServers": {
            "narsil-mcp": {
              "command": "narsil-mcp",
              "args": ["--repos", "/path/to/your/projects"]
            }
          }
        }

      VS Code with Copilot:
        Create .vscode/mcp.json in your workspace:
        {
          "servers": {
            "narsil-mcp": {
              "command": "narsil-mcp",
              "args": ["--repos", "${workspaceFolder}"]
            }
          }
        }

      Cursor:
        Create .cursor/mcp.json in your project:
        {
          "mcpServers": {
            "narsil-mcp": {
              "command": "narsil-mcp",
              "args": ["--repos", "."]
            }
          }
        }

      Documentation: https://github.com/postrv/narsil-mcp
    EOS
  end

  test do
    # Test that the binary exists and is executable
    assert_match version.to_s, shell_output("#{bin}/narsil-mcp --version")
  end
end
