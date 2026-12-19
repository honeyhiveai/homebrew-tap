class Honeyhive < Formula
  desc "CLI for interacting with the HoneyHive REST API"
  homepage "https://github.com/honeyhiveai/honeyhive-cli"
  license "MIT"

  on_macos do
    # The embedded Node 24 runtime requires macOS 13.5+. Homebrew cannot
    # express 13.5, so Ventura (13.0) is the closest floor it can enforce.
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/honeyhiveai/honeyhive-cli/releases/download/v1.12.1/honeyhive-1.12.1-macos-arm64.tar.gz"
      sha256 "61887ef1005d009ad2269036e6bafbc6b3548eec25e0be5190170116f44498bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/honeyhiveai/honeyhive-cli/releases/download/v1.12.1/honeyhive-1.12.1-linux-arm64.tar.gz"
      sha256 "2bdad89218ab28f4ba7d31f4d114a7e320a838d4b8b36990a5b450799643a608"
    end

    on_intel do
      url "https://github.com/honeyhiveai/honeyhive-cli/releases/download/v1.12.1/honeyhive-1.12.1-linux-x64.tar.gz"
      sha256 "7eb2ed0b435761109160a8fa3c1bacbe6b474ed6dbd7aa30e95de06a58ee9674"
    end
  end

  def install
    bin.install "honeyhive"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/honeyhive --version")
  end
end
