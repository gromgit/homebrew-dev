class Rolang < Formula
  desc "Tiny programming language built in C, mixing C, Rust and Go syntax"
  homepage "https://github.com/Rolang-Programmimg/rolang"
  url "https://github.com/Rolang-Programmimg/rolang/archive/refs/tags/v1.8.0.tar.gz"
  sha256 "0038e4da0c34aa5d05c842f320cd649320570b18ff2629d6bf8d831e795242ef"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/gromgit/dev"
    manifest_sha256 "c7d7477e814cbb15f3701bca34a882edd3b412ca8357e87aca23d3f5b2e2a821"
    sha256               arm64_golden_gate: "8214a52bf784c0b51f9b34b9b99b3022727a5026a85fcf932ba1df2de1e545fa"
    sha256               arm64_tahoe:       "0c438bc447e8c4709a034fa1ed5c211fe84903b1be4d4ce8e7384fa1bb001532"
    sha256               arm64_sequoia:     "7648fe75a18f305aa38910f36577526af8f864e39a98975db2e2b67d30757e2e"
    sha256 cellar: :any, arm64_linux:       "60776d7c2c3c99ea0cffadbd36459d6d6bbb45d0265f745cee5f6f81d0220b04"
    sha256 cellar: :any, x86_64_linux:      "775e38bbd37d04a2a859d7b2cec707200f427236b022d53a2833222642f3d069"
  end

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
