class Concerto < Formula
  desc "Version control for music projects, starting with Logic Pro"
  homepage "https://github.com/OfekBaroz/homebrew-concerto"
  url "https://github.com/OfekBaroz/homebrew-concerto/releases/download/v0.1.0-alpha.1/concerto-0.1.0-alpha.1-macos.tar.gz"
  version "0.1.0-alpha.1"
  sha256 "46f3dbd38a34d6236451dfb936a8af45b9b354a2b767913885f723f35203c532"

  depends_on :macos

  def install
    bin.install "concerto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/concerto --version")
  end
end
