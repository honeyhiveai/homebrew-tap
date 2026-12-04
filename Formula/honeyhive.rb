class Honeyhive < Formula
  desc "CLI for interacting with the HoneyHive REST API"
  homepage "https://github.com/honeyhiveai/honeyhive-cli"
  license "MIT"

  on_macos do
    # The embedded Node 24 runtime requires macOS 13.5+. Homebrew cannot
    # express 13.5, so Ventura (13.0) is the closest floor it can enforce.
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/honeyhiveai/honeyhive-cli/releases/download/v1.12.0/honeyhive-1.12.0-macos-arm64.tar.gz"
      sha256 "0d1be861b645c839aba31133963feb0d2c7c5fdd8fda56c7097f7c09b6498873"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/honeyhiveai/honeyhive-cli/releases/download/v1.12.0/honeyhive-1.12.0-linux-arm64.tar.gz"
      sha256 "8d5526a32207e844f91714df10154332631807ff07ee21ced444d7d3edbf4580"
    end

    on_intel do
      url "https://github.com/honeyhiveai/honeyhive-cli/releases/download/v1.12.0/honeyhive-1.12.0-linux-x64.tar.gz"
      sha256 "cbbae8e33af34efd91da5b94ea7fce8382d49ce89e292bd0ba082fcda8dda9bb"
    end
  end

  def install
    bin.install "honeyhive"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/honeyhive --version")
  end
end
