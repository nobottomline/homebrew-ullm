class Ullm < Formula
  desc "Local LLM inference engine where the model obeys (guaranteed structured output)"
  homepage "https://github.com/nobottomline/ullm"
  version "0.2.0"
  url "https://github.com/nobottomline/ullm/releases/download/v0.2.0/ullm-v0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "483a8276d6f7b12648722026377b35bf0be10ef9ea9168a3c7094eefa93a21ab"
  license "Apache-2.0"

  # Apple-Silicon-first: the release ships a prebuilt arm64 binary.
  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "ullm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ullm --version")
  end
end
