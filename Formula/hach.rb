class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.19/hach_0.1.19_darwin_arm64.tar.gz"
      sha256 "a7d669e27b9ce180cf10c448c11974130922c6db1d9e00ea4508c439a514a73e"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.19/hach_0.1.19_darwin_amd64.tar.gz"
      sha256 "e87ece2ea0168990d53fcadcbce3562ded7a836dd2046dfe5f0919f811115d56"
    end
  end

  on_linux do
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.19/hach_0.1.19_linux_amd64.tar.gz"
    sha256 "0eb57f22356517d69875107bc23ebc8d74967cc5614c10f89891df9486bdd1a7"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.19", shell_output("#{bin}/hach --version")
  end
end
