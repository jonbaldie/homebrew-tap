class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.18/hach_0.1.18_darwin_arm64.tar.gz"
      sha256 "fc019af3091f0ed3be4f3936cace69e9b9fed77e2d3bdc38b12fb9e9d2b16749"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.18/hach_0.1.18_darwin_amd64.tar.gz"
      sha256 "d981c970acbfe2ec639d71eff37a7ac939e6e13fe17974297987907183a4293b"
    end
  end

  on_linux do
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.18/hach_0.1.18_linux_amd64.tar.gz"
    sha256 "e17f6688ba5b1fea6c70443dec75f1ada6da6c0e030b3b39dfa38db23bb2ce7b"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.18", shell_output("#{bin}/hach --version")
  end
end
