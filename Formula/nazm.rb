class Nazm < Formula
  desc "Natively compiled language with specified semantics (0.9.0 preview)"
  homepage "https://nazm.dev"
  url "https://github.com/Nazm-Lang/nazm/releases/download/v0.9.0/nazm-aarch64-apple-darwin.tar.gz"
  version "0.9.0"
  sha256 "e10cf6e8218266133eba2e44ca4e4f42e03470a52f52bc3534e9f5a2f4caebb5"
  license "Apache-2.0 WITH LLVM-exception"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bin/nazm", "bin/nazm-mcp"
    doc.install "README.md", "INSTALL.txt", "NOTICE", "THIRD-PARTY-NOTICES.md", Dir["docs/*"]
    prefix.install "LICENSE", "LICENSE-CC-BY-4.0"
  end

  def caveats
    <<~EOS
      `nazm build` compiles through clang: install the Xcode Command Line Tools
      (xcode-select --install). `nazm run`, `check`, `test`, `fmt` and the
      language server need nothing else.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nazm --version")
    (testpath/"hello.nz").write "fn main() -> Int { 40 + 2 }\n"
    assert_equal "42", shell_output("#{bin}/nazm run #{testpath}/hello.nz").strip
  end
end
