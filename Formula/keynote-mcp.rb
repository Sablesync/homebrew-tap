class KeynoteMcp < Formula
  desc "MCP server for inserting 3D objects into Keynote via Accessibility APIs"
  homepage "https://github.com/Sablesync/Keynote-mcp"
  url "https://github.com/Sablesync/Keynote-mcp/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "46bc71322cb6e18b6d12f899bff8f18cd4b272049299c5c4048421f42215645b"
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
