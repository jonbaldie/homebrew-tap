class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.22/hach_0.1.22_darwin_arm64.tar.gz"
      sha256 "9bf801d0428a0e3c35e2efbaf447645b09fd51145e64ee03e846cfec27755114"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.22/hach_0.1.22_darwin_amd64.tar.gz"
      sha256 "90efbc80a5185874245b57670712a6b464d3e2523f0861983c27c86489902e41"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.22/hach_0.1.22_linux_amd64.tar.gz"
    sha256 "02afb07d30f7b38675229399791f36ddce89c7f1cc0cdbe1468abfc1794c97e5"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.22", shell_output("#{bin}/hach --version")
  end
end
