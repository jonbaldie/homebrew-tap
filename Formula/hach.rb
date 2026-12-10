class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.43/hach_0.1.43_darwin_arm64.tar.gz"
      sha256 "635499559669ad7c122a23556dce1e3e6c011ebd5be07102346e1efccf0d6eeb"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.43/hach_0.1.43_darwin_amd64.tar.gz"
      sha256 "b1b387fc92e7e15d005ddf712bf7bbf3c62848d21a33b7e4530060c23e002d92"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.43/hach_0.1.43_linux_amd64.tar.gz"
    sha256 "eb145152466286a673bea34400679e71b823b2b7c2ac503f73cadff928aa4e72"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.43", shell_output("#{bin}/hach --version")
  end
end
