class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.29/hach_0.1.29_darwin_arm64.tar.gz"
      sha256 "b9e10e604da769db606422712f14faf65a47a2240bd4da4ea89085fdf9ef3faa"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.29/hach_0.1.29_darwin_amd64.tar.gz"
      sha256 "63dce2a7c5a36b7a886a1247a4a5296d4d5eaaa06a98d868a64e0f252dce2ddb"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.29/hach_0.1.29_linux_amd64.tar.gz"
    sha256 "dd89eb40809484acb6fac842ce519b02a805db14b9245b8bcf6b93fbc5ac15af"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.29", shell_output("#{bin}/hach --version")
  end
end
