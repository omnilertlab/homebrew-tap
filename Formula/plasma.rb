class Plasma < Formula
  desc "~1MB container TUI + safe MCP server: disk reclaim, OOM diagnostics, port maps"
  homepage "https://omnilertlab.github.io/plasma/"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.3.0/plasma-macos-arm64"
      sha256 "27040ffd6d473d29cd417f44287609835037a5af57ea93196bd754486bb0e34c"
    end
    on_intel do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.3.0/plasma-macos-x86_64"
      sha256 "a86e42fc2152b690a8ae45cf85bba04971bcb073b620f45f8ebf08cda23e183e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.3.0/plasma-linux-x86_64"
      sha256 "8674e8445ed2e4519fdc8a5188618debca2cbe103c7b26cf3dc54bb3383b61a6"
    end
    on_arm do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.3.0/plasma-linux-arm64"
      sha256 "369bfd220cf62ce558718f6be8cd283392e8f6d7059f0f986d4f1e4790fc2548"
    end
  end

  def install
    bin.install Dir["plasma-*"].first => "plasma"
  end

  test do
    assert_match "plasma #{version}", shell_output("#{bin}/plasma version")
  end
end
