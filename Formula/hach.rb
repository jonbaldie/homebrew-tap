class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.35/hach_0.1.35_darwin_arm64.tar.gz"
      sha256 "09eb15982df0644dd83dc2f414bc58774220943fa2bc44cb97df19b3a02baae1"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.35/hach_0.1.35_darwin_amd64.tar.gz"
      sha256 "a438b2ab7a290426b7ee4f772727d4278d4e2c2101ddab2216428852a0f5b1cb"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.35/hach_0.1.35_linux_amd64.tar.gz"
    sha256 "f2d3371169b115197b2613265d4a5409b3e5b81fa80ebf10923cf4082d6b587f"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.35", shell_output("#{bin}/hach --version")
  end
end
