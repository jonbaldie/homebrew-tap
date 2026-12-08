class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.40/hach_0.1.40_darwin_arm64.tar.gz"
      sha256 "9fe3808c21a401d11732ff0b28e104fde9cbf4e1be148f1881cb8567158ec300"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.40/hach_0.1.40_darwin_amd64.tar.gz"
      sha256 "4d077887c27666e89dc13e18657aa52b595e4d08016f09ac3594d690b838e3ea"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.40/hach_0.1.40_linux_amd64.tar.gz"
    sha256 "497eb902eaae9fe63e1bd3e48dc683bfce928e535826c6a832da60b88184f515"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.40", shell_output("#{bin}/hach --version")
  end
end
