class Maskotto < Formula
  desc "Connect coding apps to a Maskotto workspace"
  homepage "https://github.com/bidrock/maskotto"
  url "https://raw.githubusercontent.com/bidrock/homebrew-tap/bbb182d25be80bd7d411c0be498054d4110371cd/dist/maskotto-0.3.3-08989c4d0512.tar.gz"
  version "0.3.3"
  sha256 "08989c4d0512ad4a7598e2b1c02715bd0808b646e9451cae6d414905189499a6"
  license :cannot_represent

  depends_on "python@3.14"

  def install
    libexec.install "maskotto.py", "claude-signin.py", "workspace-native.sh"
    inreplace [libexec/"maskotto.py", libexec/"claude-signin.py"], "#!/usr/bin/env python3", "#!#{formula_opt_bin("python@3.14")}/python3.14"
    bin.install_symlink libexec/"maskotto.py" => "maskotto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maskotto --version")
    assert_match "claude-desktop", shell_output("#{bin}/maskotto --help")
  end
end
