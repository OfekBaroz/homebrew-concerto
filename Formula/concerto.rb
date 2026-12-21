class Concerto < Formula
  desc "Version control for music projects, starting with Logic Pro"
  homepage "https://github.com/OfekBaroz/homebrew-concerto"
  url "https://github.com/OfekBaroz/homebrew-concerto/releases/download/v0.1.0-alpha.5/concerto-0.1.0-alpha.5-macos.tar.gz"
  version "0.1.0-alpha.5"
  sha256 "726b696b066f46fb195ffdd3c114d5bab2dae89927698d41cadeaf81281632f1"

  depends_on :macos

  def install
    bin.install "concerto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/concerto --version")
  end
end
