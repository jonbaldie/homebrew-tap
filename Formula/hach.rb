class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.47/hach_0.1.47_darwin_arm64.tar.gz"
      sha256 "37b550f8ad917d4540aaf8ecbd4ec7db19cdd852985339d15fe3668cedd1ee9b"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.47/hach_0.1.47_darwin_amd64.tar.gz"
      sha256 "a027e892e89e2efd5a9cfe389c4d2336f597ff4767f9d9bfa22217ed1d876487"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.47/hach_0.1.47_linux_amd64.tar.gz"
    sha256 "40c4146e556544ce9406b4cea2ac505a1dae6011957e7bf348ae6582f246d221"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.47", shell_output("#{bin}/hach --version")
  end
end
