class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.9.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.9.1/slcli-macos-15-intel.tar.gz"
      sha256 "4e0b6a650fd2bebf3af6439f5f164e0b0b550700d4332492fd963911cdd956e1"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.9.1/slcli-macos.tar.gz"
      sha256 "db1ed1cfbd7df0577bf66aa2cc254dfaf6d6a8671384c4f31cdc5bfe77bda2f0"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.9.1/slcli-linux.tar.gz"
    sha256 "2aed3f89cb264b166c18698f0cf03890327a3423df475f793cd07407ae9e4850"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
