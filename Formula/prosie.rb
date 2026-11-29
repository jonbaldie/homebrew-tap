class Prosie < Formula
  desc "Official command-line interface for the Prosie novel writing platform"
  homepage "https://github.com/jonbaldie/prosie-cli"
  license "MIT"
  version "0.9.0"
  version_scheme 2

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/prosie-cli/releases/download/v0.9.0/prosie_0.9.0_darwin_arm64.tar.gz"
      sha256 "023a18629cbe59709c6c1d65d4e94046c0ef9ada3df77475110d83fa2782e67f"
    end

    on_intel do
      url "https://github.com/jonbaldie/prosie-cli/releases/download/v0.9.0/prosie_0.9.0_darwin_amd64.tar.gz"
      sha256 "028f0120f2267c8a6894cc26c2d25762d072bc36a3710f02a9449193c74339b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jonbaldie/prosie-cli/releases/download/v0.9.0/prosie_0.9.0_linux_arm64.tar.gz"
      sha256 "5def96d3bd23f7272f260214cd45aa90103280215b1eca16d21e223f487b9929"
    end

    on_intel do
      url "https://github.com/jonbaldie/prosie-cli/releases/download/v0.9.0/prosie_0.9.0_linux_amd64.tar.gz"
      sha256 "05d166b40a2315678d0f832cb1165719f4a1c3d73101454525145768d14c82a8"
    end
  end

  def install
    bin.install "prosie"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.9.0", shell_output("#{bin}/prosie version")
  end
end
