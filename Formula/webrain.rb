class Webrain < Formula
  desc "Portable LLM-driven browser-automation & web-scraping MCP server"
  homepage "https://github.com/prokopis3/webrain"
  url "https://github.com/prokopis3/webrain/releases/download/v0.22.0/webrain-macos-aarch64",
      using: :nounzip
  sha256 "1e06d038aa1c221e110e6419f9687675459a64994aa0df3c4eb9cd39c8d870cb"
  version "0.22.0"
  license "MIT"

  def install
    bin.install "webrain-macos" => "webrain"
  end

  test do
    assert_match "webrain", shell_output("#{bin}/webrain doctor 2>&1")
  end
end
