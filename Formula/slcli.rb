class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.10.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.10.3/slcli-macos-15-intel.tar.gz"
      sha256 "8f5677e26a5d1eb02dcf6c17d554826acb8d5395755f35e4979d4dff0f1aed3f"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.10.3/slcli-macos.tar.gz"
      sha256 "47927e12e97e58c3830911a8e92fc0fbba496e67d2c02a2554e221cbfd4a68ea"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.10.3/slcli-linux.tar.gz"
    sha256 "c3024cfdaad63af1bdb32e90d7a8d985dfee0846c56e4aa1e151381fb85561ba"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
