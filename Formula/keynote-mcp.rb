class KeynoteMcp < Formula
  desc "MCP server for automating Keynote presentations via AppleScript and UI automation"
  homepage "https://github.com/Sablesync/Keynote-mcp"
  url "https://github.com/Sablesync/Keynote-mcp/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "631713cf7a69985af775887b3590a3e402129a1e4aeb3eeaad7fc3480d6d0111"
  license "MIT"

  depends_on :macos
  depends_on xcode: ["14.0", :build]

  def install
    chdir "Keynote-mcp" do
      system "swift", "build", "-c", "release", "--disable-sandbox"
      bin.install ".build/release/keynote-mcp"
    end
  end

  test do
    assert_predicate bin/"keynote-mcp", :exist?
  end
end
