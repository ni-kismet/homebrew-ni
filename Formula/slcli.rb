class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.9.4"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.9.4/slcli-macos-15-intel.tar.gz"
      sha256 "f7a305ea0f35b3ff22a382f11510523e0a78a3d5adc977d6e39c0117b453a7d9"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.9.4/slcli-macos.tar.gz"
      sha256 "c1f6118c3d993390fd7544f0dbf7fb31e9e7fcebb8d8ee2340d6bc8d1b86f867"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.9.4/slcli-linux.tar.gz"
    sha256 "c9583ddfc03ae9cad180859091f4c2110c84f5277e3afd7e5dfa6892b1c76afd"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
