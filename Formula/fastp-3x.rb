class Fastp3x < Formula
  desc "FASTQ preprocessor: fastp 1.3.7, 3x faster on one Apple Silicon core, same output"
  homepage "https://github.com/KenzieFeliciano/fastp-3x"
  # Filled in when the release tag is published: url, version and sha256 of the tag's source archive.
  url "https://github.com/KenzieFeliciano/fastp-3x/archive/refs/tags/v1.3.7-3x.1.tar.gz"
  version "1.3.7-3x.1"
  sha256 "SHA256_OF_RELEASE_TARBALL"
  license "MIT"
  head "https://github.com/KenzieFeliciano/fastp-3x.git", branch: "main"

  depends_on "pkgconf" => :build
  depends_on "zlib-ng-compat" => :build
  depends_on arch: :arm64
  depends_on "highway"
  depends_on "isa-l"
  depends_on :macos

  def install
    # Builds the bundled exact-output libdeflate, then fastp, with the project's own script and flags.
    system "zsh", "scripts/build-3x.sh", "-j#{ENV.make_jobs}", "INCLUDE_DIRS=vendor/libdeflate"
    # Installed as fastp-3x so it can sit next to Homebrew's own fastp.
    bin.install "fastp" => "fastp-3x"
    pkgshare.install "testdata"
  end

  def caveats
    <<~EOS
      The command is fastp-3x. It takes exactly the same options as fastp 1.3.7, for example:
        fastp-3x -i reads.fastq -o cleaned.fastq -w 1 -j report.json -h report.html

      The 3x speedup was measured with uncompressed FASTQ in and out, one worker thread (-w 1),
      on Apple Silicon. To check identical output and the speedup on your own data, see
        https://github.com/KenzieFeliciano/fastp-3x#verify-it-in-one-command
    EOS
  end

  test do
    system bin/"fastp-3x", "-i", pkgshare/"testdata/R1.fq", "-I", pkgshare/"testdata/R2.fq",
           "-o", "out1.fq", "-O", "out2.fq", "-w", "1", "-j", "report.json", "-h", "report.html"
    assert_path_exists testpath/"out1.fq"
    assert_path_exists testpath/"out2.fq"
    assert_match "\"total_reads\"", (testpath/"report.json").read
    assert_match "1.3.7", shell_output("#{bin}/fastp-3x --version 2>&1")
  end
end
