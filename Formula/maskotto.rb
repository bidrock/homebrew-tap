class Maskotto < Formula
  desc "Connect coding apps to a Maskotto workspace"
  homepage "https://maskotto.bidrock.io"
  url "https://raw.githubusercontent.com/bidrock/homebrew-tap/4b5ab3c1c22977aa9843f18cc516a558ef42b2cc/dist/maskotto-0.3.1-8decc4fc2a1c.tar.gz"
  version "0.3.1"
  sha256 "8decc4fc2a1c4e4712015ff640153a4b1c70d18891e8dfeff06ab1b364c44731"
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
