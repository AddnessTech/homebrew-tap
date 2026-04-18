class AddnessMcp < Formula
  desc "Addness MCP Server for Claude Code"
  homepage "https://github.com/AddnessTech/addness-mcp"
  version "0.7.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AddnessTech/addness-mcp/releases/download/v0.7.2/addness-mcp-darwin-arm64"
      sha256 "710e0bb45dfd177ff8c1d86b171353668efe0e9cca18bb29c507afc70e15be9f"
    else
      url "https://github.com/AddnessTech/addness-mcp/releases/download/v0.7.2/addness-mcp-darwin-amd64"
      sha256 "d6abb57e1ad789f8635c4f85e7515049546450c47fb011668bc221c26a4f4f11"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AddnessTech/addness-mcp/releases/download/v0.7.2/addness-mcp-linux-arm64"
      sha256 "8f37e2b74335e4833b4a1c3ff79009f734ae89ca9edc0b72a79b5536a87adf91"
    else
      url "https://github.com/AddnessTech/addness-mcp/releases/download/v0.7.2/addness-mcp-linux-amd64"
      sha256 "b2be91efe692d344302f0fbaa1f723d042141b7f2c7381e74c82c2896d911f69"
    end
  end

  def install
    binary_name = "addness-mcp-#{OS.mac? ? "darwin" : "linux"}-#{Hardware::CPU.arm? ? "arm64" : "amd64"}"
    bin.install binary_name => "addness-mcp"
  end

  test do
    assert_match "addness", shell_output("#{bin}/addness-mcp --help 2>&1", 1)
  end
end
