class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.7.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.7.0/slcli-macos-15-intel.tar.gz"
      sha256 "6688b0fb07eb340e46241912f04cf63b4de535b4d6b7454c734994a05455a951"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.7.0/slcli-macos.tar.gz"
      sha256 "78112a20ab3c4d7a78ceb1dc20c25b063218c6d9096327a8ff282252229be9da"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.7.0/slcli-linux.tar.gz"
    sha256 "34e6086b8aedb2176da5199dc3f2e71eb58b82ac79945a9f831109c5ebaaf324"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
