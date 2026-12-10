class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.13.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.13.1/slcli-macos-15-intel.tar.gz"
      sha256 "8ccf0764934f88689643c861792586795ec7528d2c6172fa84bd7a4cce9be2af"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.13.1/slcli-macos.tar.gz"
      sha256 "731ffb253e6a06ba2d6af0d5d9b35e2273a0ae6e7331088e29bb9e0725444acb"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.13.1/slcli-linux.tar.gz"
    sha256 "b0b91fa82ae47d5cb54382799a321ee0fbf089a994ca82db3041cb48622d17ff"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
