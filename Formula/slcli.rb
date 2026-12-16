class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.19.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.19.2/slcli-macos-15-intel.tar.gz"
      sha256 "518d2f9cd1a097daeba71f8b9a75a03843698ca3e50009168cc120ce8449e075"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.19.2/slcli-macos.tar.gz"
      sha256 "c598d8a3f84a111b2025b977aff1cc1a4d9a329de67a7918e27401e85805b10b"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.19.2/slcli-linux.tar.gz"
    sha256 "17f4ba03523ded88276e391c3583daaa759c682b2efc10dc48baf96794654c61"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
