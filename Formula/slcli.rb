class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.22.7"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.7/slcli-macos-15-intel.tar.gz"
      sha256 "e8ad64a6113ad642641942a13c25de24c3303e81f04ac5611f3f69e31da958ea"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.7/slcli-macos.tar.gz"
      sha256 "372610018d46336df586b099604d264259a575a6ba102fb6607c55128c6a5227"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.7/slcli-linux.tar.gz"
    sha256 "96efa7bc6ab0fa3689086cb28b3e731774f5522abdcf1e0511cc4178085cd6ef"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
