class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.48/hach_0.1.48_darwin_arm64.tar.gz"
      sha256 "7add7baa6a5db648fa2ff0b622aec0bf2bf0dac0071d2a5f16c7b720784b9e59"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.48/hach_0.1.48_darwin_amd64.tar.gz"
      sha256 "23c17f733b3691650d0f2f16ad34c4a4398cd4fffea3c2671e5a4e6d46b12d2c"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.48/hach_0.1.48_linux_amd64.tar.gz"
    sha256 "11b7e7f858c0fabd581f27da76d6a888301f15941575c0b0a100150663ae41d7"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.48", shell_output("#{bin}/hach --version")
  end
end
