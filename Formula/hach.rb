class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.46/hach_0.1.46_darwin_arm64.tar.gz"
      sha256 "dc39d4547ca2bf79cbfd3addfaa7c07675dbdd2874ad26643a5d66817da16cd4"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.46/hach_0.1.46_darwin_amd64.tar.gz"
      sha256 "5d44448db43fa0fc2bcdbf5b8fe8597f58f39d2749524b9b080f80ad073cac20"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.46/hach_0.1.46_linux_amd64.tar.gz"
    sha256 "e9e6e95ec5c01c8abe1ac8aae75a2c2565584d87db107a43c45892022085c162"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.46", shell_output("#{bin}/hach --version")
  end
end
