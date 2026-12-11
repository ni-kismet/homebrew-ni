class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.16.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.16.0/slcli-macos-15-intel.tar.gz"
      sha256 "14f1d8daa5e73179a49fbf006b22a8221830848e6edda3412c7ff49f5cd55362"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.16.0/slcli-macos.tar.gz"
      sha256 "5902ef5bb23f2ada1d716eb161079c49918750200bd6813b18251e21dae86537"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.16.0/slcli-linux.tar.gz"
    sha256 "2ef1705859a3bc6ee105268d7a2f2cf29297ab974ef5107ad40babaec93ba203"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
