class Concerto < Formula
  desc "Version control for music projects, starting with Logic Pro"
  homepage "https://github.com/OfekBaroz/homebrew-concerto"
  url "https://github.com/OfekBaroz/homebrew-concerto/releases/download/v0.1.0-alpha.4/concerto-0.1.0-alpha.4-macos.tar.gz"
  version "0.1.0-alpha.4"
  sha256 "f3409eb53bc7f9147e8fec071d8f6e6def60413053300ea97ecd1b8ff6e8b0f5"

  depends_on :macos

  def install
    bin.install "concerto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/concerto --version")
  end
end
