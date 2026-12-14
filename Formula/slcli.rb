class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.16.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.16.1/slcli-macos-15-intel.tar.gz"
      sha256 "67fb0b64e90c0450aa61e592b39d992e153f36d2194ac65c9a315a06264f79fd"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.16.1/slcli-macos.tar.gz"
      sha256 "76a830ea01e86577bc0ec532aa45c4a6cea8271a8d6d29ef834974dfc4df5fce"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.16.1/slcli-linux.tar.gz"
    sha256 "c09c2e5c4220f85ac998522c7dd5560871bfe994ed35568a960bd760b38c9e32"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
