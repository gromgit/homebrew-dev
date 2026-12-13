class Rolang < Formula
  desc "Tiny programming language built in C, mixing C, Rust and Go syntax"
  homepage "https://github.com/Rolang-Programmimg/rolang"
  url "https://github.com/Rolang-Programmimg/rolang/archive/refs/tags/v1.8.0.tar.gz"
  sha256 "0038e4da0c34aa5d05c842f320cd649320570b18ff2629d6bf8d831e795242ef"
  license "MIT"

  depends_on "pkg-config" => :build
  depends_on "pcre2"

  deny_network_access!

  def install
    system "make", "install", "PREFIX=#{prefix}",
           "CFLAGS=-std=c11 -O2 -Wall -Wextra -g -I#{formula_opt_include("pcre2")}"
    doc.install Dir["documentation/*"], "SPEC.md", "GUIDE.md"
    pkgshare.install "benchmarks", "examples", "study", "README.md"
  end

  test do
    (testpath/"hello.ro").write <<~EOS
      rolang::import::<quickprt>

      stack->main() {
          prt_("Hello, {}!", "world");
        }
      }
    EOS
    assert_match "Hello, world!", shell_output("#{bin}/rolang run #{testpath}/hello.ro")
  end
end
