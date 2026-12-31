class Plasma < Formula
  desc "Docker Desktop, minus the desktop: tiny native container dashboard with MCP"
  homepage "https://omnilertlab.github.io/plasma/"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.1.0/plasma-macos-arm64"
      sha256 "b93f11c57e4640045435d8995940cbdc2ab5719e46c64f7b9ac95733ad0c19b9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/omnilertlab/plasma/releases/download/v0.1.0/plasma-linux-x86_64"
      sha256 "ca5afeb63d6e6a8033a3ae655ab1118f779b152a568f4ad9be001cda6021b6dc"
    end
  end

  def install
    bin.install Dir["plasma-*"].first => "plasma"
  end

  test do
    assert_match "plasma #{version}", shell_output("#{bin}/plasma version")
  end
end
