class Webrain < Formula
  desc "Portable LLM-driven browser-automation & web-scraping MCP server"
  homepage "https://github.com/prokopis3/webrain"
  url "https://github.com/prokopis3/webrain/releases/download/v0.24.3/webrain-macos-aarch64",
      using: :nounzip
  sha256 "1f88e2c380b7e2d85b7ad8cafe8fbcfbc50ca65e1249ebdf9c3783801999fd9d"
  version "0.24.3"
  license "MIT"

  def install
    bin.install "webrain-macos" => "webrain"
  end

  test do
    assert_match "webrain", shell_output("#{bin}/webrain doctor 2>&1")
  end
end
