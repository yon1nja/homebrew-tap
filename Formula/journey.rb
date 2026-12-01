class Journey < Formula
  desc "Context persistence for engineering efforts"
  homepage "https://github.com/yon1nja/journey"
  version "0.3.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/yon1nja/journey/releases/download/v0.3.0/journey-aarch64-apple-darwin.tar.gz"
    sha256 "6d0caa2e4e737648d2ed63bd63303fdbcabf97c14b178e8629324acb834e37d4"
  end

  on_linux do
    url "https://github.com/yon1nja/journey/releases/download/v0.3.0/journey-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "6d7636c82869a6be96b4a41e327ceec0fc0a18636c781123242bfad5366fd3ba"
  end

  def install
    bin.install "journey"
  end

  test do
    system bin/"journey", "--version"
  end
end
