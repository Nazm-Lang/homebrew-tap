class Nazm < Formula
  desc "Natively compiled language with specified semantics (0.10.0 preview)"
  homepage "https://nazm.dev"
  url "https://github.com/Nazm-Lang/nazm/releases/download/v0.10.0/nazm-aarch64-apple-darwin.tar.gz"
  sha256 "d169761e8cbe071ad2295ff5701dd2881e6ad72265a69e8569ff5ee03a0edb7d"
  license "Apache-2.0" => { with: "LLVM-exception" }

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
    (testpath/"hello.nz").write "fn main() { println(40 + 2) }\n"
    assert_equal "42", shell_output("#{bin}/nazm run #{testpath}/hello.nz").strip
  end
end
