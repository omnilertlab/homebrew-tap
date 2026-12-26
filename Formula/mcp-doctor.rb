class McpDoctor < Formula
  desc "Security scanner for MCP configurations (Claude, Cursor, VS Code, Windsurf)"
  homepage "https://mcp-doctor.omnilert.tech"
  url "https://registry.npmjs.org/@omnilertlab/mcp-doctor/-/mcp-doctor-0.5.2.tgz"
  sha256 "ec99a3af76dcf0cc01039442f4dae008a6fe6a424e3a0eb6ad97f5d98504b148"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcp-doctor --version")
    (testpath/"mcp.json").write <<~JSON
      {"mcpServers": {"docs": {"url": "https://example.com/mcp"}}}
    JSON
    output = shell_output("#{bin}/mcp-doctor scan #{testpath}/mcp.json --json")
    assert_match "\"score\"", output
  end
end
