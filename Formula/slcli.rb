class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.6.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.6.0/slcli-macos-15-intel.tar.gz"
      sha256 "67c2bdfa2a1420ffef230d9e5459434f43273ac4e28bdf8eaf408ca937e2f966"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.6.0/slcli-macos.tar.gz"
      sha256 "6aba01c7ddd8669fbd2096d537cd04a5b6adc6ea8c36a9c2a0f0dd51d51337e8"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.6.0/slcli-linux.tar.gz"
    sha256 "49503f8d41177eb0be5a1bdb9ab7577fe5afba37b02e808b97bef3436fd82778"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
