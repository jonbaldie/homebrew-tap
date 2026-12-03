class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.20/hach_0.1.20_darwin_arm64.tar.gz"
      sha256 "a6bcbce760b9f01e09ca0b0c2489759ec7a5b3649b7bea6b3d1291d412fd8b08"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.20/hach_0.1.20_darwin_amd64.tar.gz"
      sha256 "5311d4aa7cee7338889259fe28485908e1725c7975c009b4e9b1914d78b57389"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.20/hach_0.1.20_linux_amd64.tar.gz"
    sha256 "02add0084fe067479ad237c804b647f680beddc2f79940b94b5de3ff4963d629"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.20", shell_output("#{bin}/hach --version")
  end
end
