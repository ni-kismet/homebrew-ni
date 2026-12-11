class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.15.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.15.2/slcli-macos-15-intel.tar.gz"
      sha256 "52b556d2c0c83b7751d691e3ed6d9b5abe7f391f110379dd574d923edc92b300"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.15.2/slcli-macos.tar.gz"
      sha256 "90a686cd8661ce90b27e5a65d8999d70f4c70c90f4cfb3b5db5746a4424409dd"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.15.2/slcli-linux.tar.gz"
    sha256 "2d09cb14c5979c19593e9ee474704ad5831a06338587b409172109811aae9202"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
