class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.27/hach_0.1.27_darwin_arm64.tar.gz"
      sha256 "0da1985d6d022c11af429d0b19f274a3db7cf269213f071fe2b7127d1a7832b6"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.27/hach_0.1.27_darwin_amd64.tar.gz"
      sha256 "d2dc9d5a236dbdb4e58e8d4c568ab3f26e8fef1ac29110f130c8ca7213d93657"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.27/hach_0.1.27_linux_amd64.tar.gz"
    sha256 "9e086c3300acef5b602a3f3db8e125d7d415ef2293aa4f4b81459d6dc9249bb6"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.27", shell_output("#{bin}/hach --version")
  end
end
