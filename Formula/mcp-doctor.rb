class McpDoctor < Formula
  desc "Security scanner for MCP configurations (Claude, Cursor, VS Code, Windsurf)"
  homepage "https://mcp-doctor.omnilert.tech"
  url "https://registry.npmjs.org/@omnilertlab/mcp-doctor/-/mcp-doctor-0.3.1.tgz"
  sha256 "3d76b15ea9aa2107b7f84a7d3b996151f7e928949fe825644cd9cce1e9fc9025"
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
