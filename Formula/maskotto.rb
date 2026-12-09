class Maskotto < Formula
  desc "Connect coding apps to a Maskotto workspace"
  homepage "https://maskotto.bidrock.io"
  url "https://raw.githubusercontent.com/bidrock/homebrew-tap/39c233e2ac57b9f25a85bc7822ba0eb71abda799/dist/maskotto-0.3.2.tar.gz"
  version "0.3.2"
  sha256 "dec05a3e1f5df0c437477fb7be306b7653b281a85a76bfdf4882d1fe2f055ad2"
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
