class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.12.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.12.1/slcli-macos-15-intel.tar.gz"
      sha256 "6392d97e41cd204207956db832ff895aed62fa6761c5e1cbfa036005a94baa24"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.12.1/slcli-macos.tar.gz"
      sha256 "a9d304bcacc607b68153ab83bf06cfb6159aecb342c4dd3eeda62aed97db15bb"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.12.1/slcli-linux.tar.gz"
    sha256 "becbe4b47a2bcc3596eb2bc0e528ecf5574c46e519b8a14c0854c53008149d6e"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
