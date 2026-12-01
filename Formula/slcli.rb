class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.5.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.5.0/slcli-macos-15-intel.tar.gz"
      sha256 "7ae29fafd99fc2bd6480ebd2d035d3e2345d562627f2108032c4a71e67dae58d"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.5.0/slcli-macos.tar.gz"
      sha256 "7b39d23a798baa82b2a7d4d84920c9f3082aec64b41998010a8282ddff8828a8"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.5.0/slcli-linux.tar.gz"
    sha256 "5fccb44762fb5a07eacd464a1be37c3f655d8e44489ac80755fbb051ad1c485d"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
