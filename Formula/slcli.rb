class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.14.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.14.0/slcli-macos-15-intel.tar.gz"
      sha256 "e8a6cfc29e95fae616c2fba43e4c531a5de9a4509e1ac71751b3934ee16fa6a5"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.14.0/slcli-macos.tar.gz"
      sha256 "3418d27668b64aff2e0099af20fb74fd3ca476365f09e7000d0d8850a62a9e40"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.14.0/slcli-linux.tar.gz"
    sha256 "08eb1c2007bf5b93cb280407716959fa387a51f0106a19df108fc166f8cf1cf3"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
