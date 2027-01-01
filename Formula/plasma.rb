class Plasma < Formula
  desc "~1MB container TUI + safe MCP server: compose stacks, disk reclaim, OOM diagnostics"
  homepage "https://omnilertlab.github.io/plasma/"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.4.0/plasma-macos-arm64"
      sha256 "445c7dcc0dbada07c9b3ad0b679c889c2a1b4c575f62b190e3b8bd1c4e53303e"
    end
    on_intel do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.4.0/plasma-macos-x86_64"
      sha256 "a4c7c4b24b415a79b07bbbc3b98d8c76cc57bc05d72d6c031186d925c599f56b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.4.0/plasma-linux-x86_64"
      sha256 "120fcc938f528f8e568003e8c24cadbbcb553a73a8be5bde91318b3c0318800e"
    end
    on_arm do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.4.0/plasma-linux-arm64"
      sha256 "72704fce998bd76b3b7892e9c9059dd4490bd9de88c00a8ede31b945c2cb2fe7"
    end
  end

  def install
    bin.install Dir["plasma-*"].first => "plasma"
  end

  test do
    assert_match "plasma #{version}", shell_output("#{bin}/plasma version")
  end
end
