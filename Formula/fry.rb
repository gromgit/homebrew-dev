class Fry < Formula
  desc "FatScript interpreter"
  homepage "https://fatscript.org/en/"
  # puil from git tag to get submodules
  url "https://gitlab.com/fatscript/fry.git",
    tag:      "v4.8.0",
    revision: "41379766bad694b673b5d14050ecf096fde60da9"
  license "GPL-3.0-only"

  bottle do
    root_url "https://ghcr.io/v2/gromgit/dev"
    manifest_sha256 "46c59327037f3114e3332eb4aa88c481bdd5b9fae123f111db6f1d892840bf86"
    sha256 cellar: :any, arm64_golden_gate: "a438ed0e01a659f73723cb2100f8119ff216ec8e0a448f4ce1667dd27384d84c"
    sha256 cellar: :any, arm64_tahoe:       "240901a34a6c381944f96f621c37fb79b24b152da46b7faf759ad589d74ab319"
    sha256 cellar: :any, arm64_sequoia:     "b80089fc8790acc0be97a6c4600f0e08fd09a71b56f37a664b050a96ee2e40bd"
    sha256 cellar: :any, arm64_linux:       "81e6e1e8bc761b52f56af7937fa2e9e5db53f6657f9ff3ae6d5bcfb38181b050"
    sha256 cellar: :any, x86_64_linux:      "db5f25857427a06fb446cb9c24b3a9f48d8f101ebedf84ec4175597c229c4271"
  end

  depends_on "curl"
  depends_on "libffi"
  depends_on "openssl@4"

  def install
    ENV["CONT_IMG_VER"] = version
    ENV["useNCurses"] = "1"
    system "./compile.sh"
    bin.install "bin/fry"
    man1.install "man/fry.1"
    pkgshare.install "benchmark", "extras", "sample", "test"
  end

  test do
    assert_match "current time in Beijing", shell_output("#{bin}/fry #{pkgshare}/sample/timezones.fat")
  end
end
