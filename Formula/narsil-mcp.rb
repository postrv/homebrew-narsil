class NarsilMcp < Formula
  desc "Blazingly fast MCP server for code intelligence"
  homepage "https://github.com/postrv/narsil-mcp"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/postrv/narsil-mcp/releases/download/v1.8.0/narsil-mcp-v1.8.0-macos-x86_64.tar.gz"
      sha256 "9d5aea3f943b58f673997d868df405b223b8fee651f7890378c6ab5e7e33f294"
    elsif Hardware::CPU.arm?
      url "https://github.com/postrv/narsil-mcp/releases/download/v1.8.0/narsil-mcp-v1.8.0-macos-aarch64.tar.gz"
      sha256 "da1a6b55fcd3499d195dbe1578b01527dbd7a92c0b6b1515000dcd2f340fd18e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/postrv/narsil-mcp/releases/download/v1.8.0/narsil-mcp-v1.8.0-linux-x86_64.tar.gz"
      sha256 "e27927d0e3422a7bf5bfa33979094d5096474342d2fe6a55b29effd9e3edeb2d"
    elsif Hardware::CPU.arm?
      url "https://github.com/postrv/narsil-mcp/releases/download/v1.8.0/narsil-mcp-v1.8.0-linux-aarch64.tar.gz"
      sha256 "e6d9ec84d8778125ee786d16aef05be668863e6dbafb0794815ddf5e34a70061"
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
