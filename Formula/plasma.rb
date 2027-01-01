class Plasma < Formula
  desc "~1MB container TUI + safe MCP server: compose stacks, disk reclaim, OOM diagnostics"
  homepage "https://omnilertlab.github.io/plasma/"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.5.0/plasma-macos-arm64"
      sha256 "cf7f411790ec0052fbf1e5af3097bec5a7f68a6a747f1e5bc69226c2444cf51e"
    end
    on_intel do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.5.0/plasma-macos-x86_64"
      sha256 "30817a4b2a21cb42687c982887cdbc6aa59016c5700739574e6739f9d79edd3c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.5.0/plasma-linux-x86_64"
      sha256 "3cfd3db3d5ca62f1544945cd76e8a85af79c601143501245880b408d34f48666"
    end
    on_arm do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.5.0/plasma-linux-arm64"
      sha256 "b1900526cb08353ea772da246425d0583bb3986a8694fb07f0104646e902bec8"
    end
  end

  def install
    bin.install Dir["plasma-*"].first => "plasma"
  end

  test do
    assert_match "plasma #{version}", shell_output("#{bin}/plasma version")
  end
end
