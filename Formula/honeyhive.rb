class Honeyhive < Formula
  desc "CLI for interacting with the HoneyHive REST API"
  homepage "https://github.com/honeyhiveai/honeyhive-cli"
  license "MIT"

  on_macos do
    # The embedded Node 24 runtime requires macOS 13.5+. Homebrew cannot
    # express 13.5, so Ventura (13.0) is the closest floor it can enforce.
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/honeyhiveai/honeyhive-cli/releases/download/v1.11.0/honeyhive-1.11.0-macos-arm64.tar.gz"
      sha256 "6eb723134a45b528f08c1c147d3f29e2be683f3a8685c183f5c1c52aa3e3a86e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/honeyhiveai/honeyhive-cli/releases/download/v1.11.0/honeyhive-1.11.0-linux-arm64.tar.gz"
      sha256 "1579db7bc8065c570a2bfc7763ae9ebc14dd200eab9031dacd7682dcfc2e2b99"
    end

    on_intel do
      url "https://github.com/honeyhiveai/honeyhive-cli/releases/download/v1.11.0/honeyhive-1.11.0-linux-x64.tar.gz"
      sha256 "3dfcc61261167e3d366722103cc723866f2bc06e175783739aef716b60896a67"
    end
  end

  def install
    bin.install "honeyhive"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/honeyhive --version")
  end
end
