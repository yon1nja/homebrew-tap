class Journey < Formula
  desc "Context persistence for engineering efforts"
  homepage "https://github.com/yon1nja/journey"
  url "https://github.com/yon1nja/journey/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "f21c9b53217301f8fcc37733b68af23bca5e22468e86dd757b2038085fb35952"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    ENV["JOURNEY_HOME"] = testpath/".journey"
    system bin/"journey", "new", "Homebrew Test", "--description", "formula test"
    assert_match "homebrew-test", shell_output("#{bin}/journey list --non-interactive")
    assert_path_exists testpath/".journey/journeys/homebrew-test/journey.yaml"
  end
end
