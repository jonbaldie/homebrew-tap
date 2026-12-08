class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.42/hach_0.1.42_darwin_arm64.tar.gz"
      sha256 "7ce96449917845ca3209cca74d0ac13e277f3ae4ad6a08a5ed091088cae79361"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.42/hach_0.1.42_darwin_amd64.tar.gz"
      sha256 "b07596749d8ce63f25dc02e857402334afbb599aff5aa93b3786a71738121397"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.42/hach_0.1.42_linux_amd64.tar.gz"
    sha256 "44eea0628d296b1fef6b025438ea239006ab240eb207e29e9ce9e2948ad09a76"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.42", shell_output("#{bin}/hach --version")
  end
end
