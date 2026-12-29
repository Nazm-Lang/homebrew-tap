class Nazm < Formula
  desc "Natively compiled language with specified semantics (0.13.0 preview)"
  homepage "https://nazm.dev"
  license "Apache-2.0" => { with: "LLVM-exception" }

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/Nazm-Lang/nazm/releases/download/v0.13.0/nazm-aarch64-apple-darwin.tar.gz"
    sha256 "a85c832165ed5dd5e9e216bb8e26f74c9a540c2af217a35f9ff0899177ddc9f5"
  else
    url "https://github.com/Nazm-Lang/nazm/releases/download/v0.13.0/nazm-x86_64-apple-darwin.tar.gz"
    sha256 "798532db4d6dbd96472c25869581d7a22322815a86a3bd6e4daff0dd286eac27"
  end

  def install
    # `nazm` finds its stages (libexec/nazm/) beside the bin/ it runs from, which Homebrew's symlinks
    # would hide: keep the archive's layout whole under libexec and point NAZM_LIBEXEC at it.
    libexec.install "bin", "libexec"
    (bin/"nazm").write_env_script libexec/"bin/nazm", NAZM_LIBEXEC: libexec/"libexec/nazm"
    (bin/"nazm-mcp").write_env_script libexec/"bin/nazm-mcp", NAZM_LIBEXEC: libexec/"libexec/nazm"
    doc.install "README.md", "INSTALL.txt", "NOTICE", "THIRD-PARTY-NOTICES.md", Dir["docs/*"]
    prefix.install "LICENSE", "LICENSE-CC-BY-4.0"
  end

  def caveats
    <<~EOS
      `nazm build` compiles through clang: install the Xcode Command Line Tools
      (xcode-select --install). `nazm run --interpret`, `check`, `fmt` and the
      language server need nothing else.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nazm --version")
    (testpath/"hello.nz").write "fn main() { println(40 + 2) }\n"
    assert_equal "42", shell_output("#{bin}/nazm run --interpret #{testpath}/hello.nz").strip
  end
end
