class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.22.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.0/slcli-macos-15-intel.tar.gz"
      sha256 "bd2b8e791caa70d1bd9ba6e4c8fa7974291e460e8c6b42e0cbbe1a66810c5da9"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.0/slcli-macos.tar.gz"
      sha256 "b91be604332e73deed4551536698ae79228af3479d3333c5ad39043b266f1c57"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.0/slcli-linux.tar.gz"
    sha256 "8bfb2dc9dac5f265edae733442483f5d060aaf932c0d8ad80dd7acccfcd1d3e6"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
