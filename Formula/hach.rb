class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.21/hach_0.1.21_darwin_arm64.tar.gz"
      sha256 "3f62215f8ca7b04e4799ced1fbf3b44fd0c25651443281a56b98c7211523115a"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.21/hach_0.1.21_darwin_amd64.tar.gz"
      sha256 "3d5e1e63248ffa88d214f897f2b247c22607a815e70a87b5858b6543dfc92ecd"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.21/hach_0.1.21_linux_amd64.tar.gz"
    sha256 "7e5828e8e41134d30b09bf05c0611f413dc0b3db57494a0f75c9915f034544e9"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.21", shell_output("#{bin}/hach --version")
  end
end
