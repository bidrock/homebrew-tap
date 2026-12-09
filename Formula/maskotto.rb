class Maskotto < Formula
  desc "Connect coding apps to a Maskotto workspace"
  homepage "https://maskotto.bidrock.io"
  url "https://raw.githubusercontent.com/bidrock/homebrew-tap/8fd49579da2e354a7aa92f50b14e7e28d0325fce/dist/maskotto-0.3.0-6fa2941f3f8d.tar.gz"
  version "0.3.0"
  sha256 "6fa2941f3f8d4816303a2ad0f642ffd6a712d9d493acf25c0c1d58920d4031e7"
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
