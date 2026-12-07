class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.38/hach_0.1.38_darwin_arm64.tar.gz"
      sha256 "2776caf8f0f6ef781742ec091840f81f4da3fd65fdc1aa80ee99ff7c94ae0dfb"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.38/hach_0.1.38_darwin_amd64.tar.gz"
      sha256 "8ca4bbc50acfcf416f04ae291d2bb218ad2c69fd5161f1142f7d518b6e4016a3"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.38/hach_0.1.38_linux_amd64.tar.gz"
    sha256 "df9abd026922d6bc0580812ee03e4a2d2d32b1191fa0ab5385a0d8a49d152dfc"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.38", shell_output("#{bin}/hach --version")
  end
end
