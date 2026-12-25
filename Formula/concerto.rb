class Concerto < Formula
  desc "Version control for music projects, starting with Logic Pro"
  homepage "https://github.com/OfekBaroz/homebrew-concerto"
  url "https://github.com/OfekBaroz/homebrew-concerto/releases/download/v0.1.0-alpha.6/concerto-0.1.0-alpha.6-macos.tar.gz"
  version "0.1.0-alpha.6"
  sha256 "a5a7b0c1d8936beedfefb25625ea0436929cbd15fd6b0350365d9f5941bacc20"

  depends_on :macos

  def install
    bin.install "concerto"
    prefix.install "Concerto.app"
  end

  def caveats
    <<~TEXT
      Concerto also has a menu bar app. To set it up, or update it to this version:
        concerto app
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/concerto --version")
    system "codesign", "--verify", "--deep", "--strict", prefix/"Concerto.app"
  end
end
