class Plasma < Formula
  desc "Sub-1MB container TUI + safe MCP server: disk reclaim, OOM diagnostics, port maps"
  homepage "https://omnilertlab.github.io/plasma/"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.2.0/plasma-macos-arm64"
      sha256 "6d8864985c843d8e7967dc98fc783528166dc753d7dd7f151815d7c87ab2b843"
    end
    on_intel do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.2.0/plasma-macos-x86_64"
      sha256 "1124cd58b9fb51be15dcec2e2e0f62dd96de215abe002af121e8b11183e82b79"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.2.0/plasma-linux-x86_64"
      sha256 "7176ed3abcb31d8709f1c8b389a2b5b78701d3eee70d36c1770845dce4805cc9"
    end
    on_arm do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.2.0/plasma-linux-arm64"
      sha256 "7eb85fa9277f1f662106a67ff153b1aa02322e545829f3e2d6102fb6cd902501"
    end
  end

  def install
    bin.install Dir["plasma-*"].first => "plasma"
  end

  test do
    assert_match "plasma #{version}", shell_output("#{bin}/plasma version")
  end
end
