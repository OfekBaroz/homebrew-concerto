class Concerto < Formula
  desc "Version control for music projects, starting with Logic Pro"
  homepage "https://github.com/OfekBaroz/homebrew-concerto"
  url "https://github.com/OfekBaroz/homebrew-concerto/releases/download/v0.1.0-alpha.7/concerto-0.1.0-alpha.7-macos.tar.gz"
  version "0.1.0-alpha.7"
  sha256 "eef05bb8e5fbc10c6b4799006324aac556c409890dbe8223d49fbd0b70c38baf"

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
