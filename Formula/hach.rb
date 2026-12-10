class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.44/hach_0.1.44_darwin_arm64.tar.gz"
      sha256 "bd036c2890e88b5af8698b7a203976d2f1ffe99b7cc30203b63a7d380fb954f9"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.44/hach_0.1.44_darwin_amd64.tar.gz"
      sha256 "d2a39aa1c0713662344372fe5c004ae01a50eaebd9b64f35b070c6c4cab266a9"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.44/hach_0.1.44_linux_amd64.tar.gz"
    sha256 "ac958361dd47d9d110ffb0d5cfb2f65218ef07aefdb2cdb57f96d5bbe5de4acf"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.44", shell_output("#{bin}/hach --version")
  end
end
