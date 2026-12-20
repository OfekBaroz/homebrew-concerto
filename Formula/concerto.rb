class Concerto < Formula
  desc "Version control for music projects, starting with Logic Pro"
  homepage "https://github.com/OfekBaroz/homebrew-concerto"
  url "https://github.com/OfekBaroz/homebrew-concerto/releases/download/v0.1.0-alpha.3/concerto-0.1.0-alpha.3-macos.tar.gz"
  version "0.1.0-alpha.3"
  sha256 "4393fa079f8acb595a20cde273654ec439d0eb7387406a5d34505662859e6883"

  depends_on :macos

  def install
    bin.install "concerto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/concerto --version")
  end
end
