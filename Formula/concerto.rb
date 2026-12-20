class Concerto < Formula
  desc "Version control for music projects, starting with Logic Pro"
  homepage "https://github.com/OfekBaroz/homebrew-concerto"
  url "https://github.com/OfekBaroz/homebrew-concerto/releases/download/v0.1.0-alpha.2/concerto-0.1.0-alpha.2-macos.tar.gz"
  version "0.1.0-alpha.2"
  sha256 "699252febf9a4e5de7deb7d2643cb8409b40aca0b962ce00e5786950109c4e0f"

  depends_on :macos

  def install
    bin.install "concerto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/concerto --version")
  end
end
