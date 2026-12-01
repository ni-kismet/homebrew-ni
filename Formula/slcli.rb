class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.6.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.6.1/slcli-macos-15-intel.tar.gz"
      sha256 "54861672516b29f71ce73d6e984f07761bab387f9ef8a59fd0678e15092cb395"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.6.1/slcli-macos.tar.gz"
      sha256 "eb077e09aed6a4c163ecfe78313aa0efdee9002f6e88fad01f00b16e940d8d8d"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.6.1/slcli-linux.tar.gz"
    sha256 "3bbe6ac404c483690e446e92dd6ebfb231093826d2f9628a9d98f9a757f13f4b"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
