class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.19.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.19.0/slcli-macos-15-intel.tar.gz"
      sha256 "34313a373ebc8dd97810fc141473396881f5613746a7de2fd217466418d56184"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.19.0/slcli-macos.tar.gz"
      sha256 "2846fb385242ba78c924c2f767350847736b295faf23d5a16545aa8707e205d8"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.19.0/slcli-linux.tar.gz"
    sha256 "c68ebb6d3704020b6ad7f55a7a42b8b6396b7c3ab67caec2f6d7cc18fc374c7b"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
