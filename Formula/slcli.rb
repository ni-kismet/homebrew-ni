class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.22.6"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.6/slcli-macos-15-intel.tar.gz"
      sha256 "1caf2572db642ad89bb1d0ea7c5d3132a2de85066788be9bf5a9b7ebd2259304"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.6/slcli-macos.tar.gz"
      sha256 "0f72bfa18222d98f1ee116fadf70599ee9cb3092129a705d4378e2e5ad5357e3"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.6/slcli-linux.tar.gz"
    sha256 "d239dae6ef265b966b3add72dc99ded1f5c261d2e77dcabba1805d9c8831509c"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
