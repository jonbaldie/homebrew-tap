class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.41/hach_0.1.41_darwin_arm64.tar.gz"
      sha256 "9aa93d1e19870fb4f0de25ae91e00dbf45de23e4f2546b9b9a9184f68747acbb"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.41/hach_0.1.41_darwin_amd64.tar.gz"
      sha256 "61efb4ed76240eafc9b9a1c2df7c5d9443b80718f285812d1c7bc87f2254a322"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.41/hach_0.1.41_linux_amd64.tar.gz"
    sha256 "53586668b3cb11b276896314b65313bbf087807c488a84a6d894dcb92ae75070"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.41", shell_output("#{bin}/hach --version")
  end
end
