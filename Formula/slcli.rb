class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.8.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.8.1/slcli-macos-15-intel.tar.gz"
      sha256 "24a0f718b81a800ebb67ba2cc830ecda4b4c61a64020b45998f499dc2ec49491"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.8.1/slcli-macos.tar.gz"
      sha256 "323fb5250b034f2533f2723851d72ccd62b4cf9b24a17b2584ac36ae496e0884"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.8.1/slcli-linux.tar.gz"
    sha256 "d033aa295f31930a2fcdc30a8cecaeb96a9e903e725b6a87524829c928b4082d"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
