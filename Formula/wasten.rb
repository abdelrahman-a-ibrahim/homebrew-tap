# Cloud Wasten: https://github.com/abdelrahman-a-ibrahim/cloud-wasten-dist
class Wasten < Formula
  desc "Find wasted cloud spend in one command (read-only, AWS)"
  homepage "https://cloud-wasten.pages.dev"
  version "0.2.0"
  license :cannot_represent # proprietary; see the project LICENSE

  DIST = "https://github.com/abdelrahman-a-ibrahim/cloud-wasten-dist/releases/download"

  on_macos do
    on_arm do
      url "#{DIST}/v#{version}/wasten-#{version}-macos-arm64.tar.gz"
      sha256 "892bdd65b6828d3f9e9e0a3d59cb5eca84ff8de4803492073d78ec9050f83765"
    end
    # The beta has no Intel build; without this, Intel Macs get a confusing error.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "#{DIST}/v#{version}/wasten-#{version}-linux-arm64.tar.gz"
      sha256 "14dc88034aaf6ffbf08abfd0cae7e26ca2ef7af3645dda73c78badf4aca18b59"
    end
    on_intel do
      url "#{DIST}/v#{version}/wasten-#{version}-linux-x64.tar.gz"
      sha256 "f4a64ea45957248f363502fe9de495f4bb29f1e440a0aedc7dee75dd00991eb7"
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
