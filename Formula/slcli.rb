class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.13.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.13.0/slcli-macos-15-intel.tar.gz"
      sha256 "03b047be18467762ef0ce670bcc6c9b43dfcb4323e6bc2b76b4a1cace1807b10"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.13.0/slcli-macos.tar.gz"
      sha256 "4f169e48001b8d515eff03ea8a93a89d54a1047319cb71f18b54d676cb88de60"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.13.0/slcli-linux.tar.gz"
    sha256 "cdba2eea7eea5294e5a04ff1e7b64fac82d7b1a89166ada508d759e5cc45dcf5"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
