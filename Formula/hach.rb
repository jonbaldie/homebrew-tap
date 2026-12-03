class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.26/hach_0.1.26_darwin_arm64.tar.gz"
      sha256 "7ca62995520bfc7903756d13daf03fd7451eaee0e185c27470d8003f8fd5f0ee"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.26/hach_0.1.26_darwin_amd64.tar.gz"
      sha256 "53dbc766457238ce43ccb005608e640c04efe3cbc757078a1aba42b4ce1d7c83"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.26/hach_0.1.26_linux_amd64.tar.gz"
    sha256 "50f01a2ffafff715e71de878a865c05a5ad0f93f3995e1462c3a07374c853fe7"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.26", shell_output("#{bin}/hach --version")
  end
end
