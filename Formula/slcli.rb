class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.12.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.12.0/slcli-macos-15-intel.tar.gz"
      sha256 "422850e59363aee77ba5ca20b06f9d3cd2c94a28419c26c382b8f91f40ac8efa"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.12.0/slcli-macos.tar.gz"
      sha256 "fe7b42f2f7af714478d03903cdb3974c4fb8ab88edb95abadad5137dfd6b98ea"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.12.0/slcli-linux.tar.gz"
    sha256 "fb7fc4d42e7253835e23b5b6457e6802abdba50c9295a45df5c825d7ee180c17"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
