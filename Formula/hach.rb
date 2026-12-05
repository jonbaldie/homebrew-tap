class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.31/hach_0.1.31_darwin_arm64.tar.gz"
      sha256 "32ead0b12a08897ce4ce614a71e12a7075b11fcfda83d003f970909f6ae02383"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.31/hach_0.1.31_darwin_amd64.tar.gz"
      sha256 "1f448d83421a3bcefbe67e0e7727431a641fc222bfa8c031899d094df22e3372"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.31/hach_0.1.31_linux_amd64.tar.gz"
    sha256 "ea5e90d3266a3e7f19a44066f2b02c113b279905fab0c16a213440837fe0850e"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.31", shell_output("#{bin}/hach --version")
  end
end
