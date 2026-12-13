class Webrain < Formula
  desc "Portable LLM-driven browser-automation & web-scraping MCP server"
  homepage "https://github.com/prokopis3/webrain"
  url "https://github.com/prokopis3/webrain/releases/download/v0.24.0/webrain-macos-aarch64",
      using: :nounzip
  sha256 "b5f83d9d30100a2fc2f0d399edb3939ad46d8960cc0799ec1b22cb4075aa723a"
  version "0.24.0"
  license "MIT"

  def install
    bin.install "webrain-macos" => "webrain"
  end

  test do
    assert_match "webrain", shell_output("#{bin}/webrain doctor 2>&1")
  end
end
