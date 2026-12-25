class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.49/hach_0.1.49_darwin_arm64.tar.gz"
      sha256 "59ad6511a9df161e66563738d60819deea1c4e592698601653f3f7e0cd946516"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.49/hach_0.1.49_darwin_amd64.tar.gz"
      sha256 "4f4ace7afb92924be469c9cfa910679c897665172c114d609e854803ead7e91c"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.49/hach_0.1.49_linux_amd64.tar.gz"
    sha256 "2db386c3c66addfc0fd1424e0ed8ff3352a72883b1d579354ce7aed4ee02f4c5"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.49", shell_output("#{bin}/hach --version")
  end
end
