class Fry < Formula
  desc "FatScript interpreter"
  homepage "https://fatscript.org/en/"
  # puil from git tag to get submodules
  url "https://gitlab.com/fatscript/fry.git",
    tag:      "v4.9.1",
    revision: "3b37d08cd15bd77b010e3d8a89179feba46c3f16"
  license "GPL-3.0-only"

  bottle do
    root_url "https://ghcr.io/v2/gromgit/dev"
    manifest_sha256 "d565cac50b3c80ff4a512ce5f3dc8c8abb14f52b3ddb2d8832eb2d81226b6637"
    sha256 cellar: :any, arm64_golden_gate: "f27e872d8885d83e08a2236a65e6b6a07df671c73675f975e06ebfff4b3d429b"
    sha256 cellar: :any, arm64_tahoe:       "b50398bc217aa331d44c1cda7df8c33f575093db28571c69c103d4eb330025e0"
    sha256 cellar: :any, arm64_sequoia:     "228f4144c92872e0c9b724112dc2edc5a957e9d92eb556a6ea81bd24f8be112b"
    sha256 cellar: :any, arm64_linux:       "ea90c5f0048a7bd35c5532df71737d5f7eb0225b59c4b3e9754ef748bc92214b"
    sha256 cellar: :any, x86_64_linux:      "e6fa364f67b266f288ee9e1fac59376e5f11f3ce1c23dbdfe3f3837654498b1a"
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
