class CircuitSpice < Formula
  desc "Small SPICE-like circuit simulator in pure Python"
  homepage "https://github.com/glime32/circuit-spice"
  url "https://github.com/glime32/circuit-spice/releases/download/v1.1.0/circuit-spice-1.1.0.tar.gz"
  sha256 "d58a1ef586bc949bf009024f3a01c4210df77da5a51b8ccd62a634f93f6d36f5"
  license "MIT"

  depends_on "python@3.13"

  def install
    inreplace "circuit.py", "#!/usr/bin/env python3", "#!#{Formula["python@3.13"].opt_bin}/python3.13"
    bin.install "circuit.py" => "circuit-spice"
    pkgshare.install "exemples"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/circuit-spice --version")
    system bin/"circuit-spice", pkgshare/"exemples/rc.cir", "--sans-texte"
  end
end
