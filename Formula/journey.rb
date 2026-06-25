class Journey < Formula
  desc "Context persistence for engineering efforts"
  homepage "https://github.com/yon1nja/journey"
  url "https://github.com/yon1nja/journey/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "97150e17f1dc8110eb35810b9befa40bd1bee00fcfeeeaad877c74f1f04ae7d8"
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
