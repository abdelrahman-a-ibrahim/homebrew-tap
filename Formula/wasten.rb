# Cloud Wasten: https://github.com/abdelrahman-a-ibrahim/cloud-wasten-dist
class Wasten < Formula
  desc "Find wasted cloud spend in one command (read-only, AWS)"
  homepage "https://cloud-wasten.pages.dev"
  version "0.3.0"
  license :cannot_represent # proprietary; see the project LICENSE

  DIST = "https://github.com/abdelrahman-a-ibrahim/cloud-wasten-dist/releases/download"

  on_macos do
    on_arm do
      url "#{DIST}/v#{version}/wasten-#{version}-macos-arm64.tar.gz"
      sha256 "930c1a290ecc197cc219c8935f5df13fd3b61f1e5844b1caea0a9c896f3c35a1"
    end
    # The beta has no Intel build; without this, Intel Macs get a confusing error.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "#{DIST}/v#{version}/wasten-#{version}-linux-arm64.tar.gz"
      sha256 "2a31b4ca590e103cd3514d99344bb06b5b6a85d48597eb1e204ee17df9018788"
    end
    on_intel do
      url "#{DIST}/v#{version}/wasten-#{version}-linux-x64.tar.gz"
      sha256 "e97e34ab346c15ad05ec090df48cf7a245ae0b8d22e0a6e9e79db50f21b187c9"
    end
  end

  def install
    # The archive is the Nuitka standalone folder: the binary plus the files it
    # needs at runtime. Keep them together in libexec and expose just `wasten`.
    libexec.install Dir["*"]
    (bin/"wasten").write_env_script libexec/"wasten", {}
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wasten version")
  end
end
