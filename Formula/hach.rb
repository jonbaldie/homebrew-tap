class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.23/hach_0.1.23_darwin_arm64.tar.gz"
      sha256 "0ff37f90bef1501bf44a43ddf14a1f721bca16fc21b300c08ecefd86eccb13e1"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.23/hach_0.1.23_darwin_amd64.tar.gz"
      sha256 "1d09a91f04fe7f5d41273907307c1d6b213e6d8d10a9f5851d1b91e78ac29255"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.23/hach_0.1.23_linux_amd64.tar.gz"
    sha256 "531f9a9423bdcbcdfdab05e4bc54c44dca2d19e21d2e16e195b0762d15343da9"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.23", shell_output("#{bin}/hach --version")
  end
end
