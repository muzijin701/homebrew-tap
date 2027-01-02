class MatlabShell < Formula
  desc "Interactive terminal MATLAB workspace (TUI)"
  homepage "https://github.com/muzijin701/matlab-shell"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/muzijin701/matlab-shell/releases/download/v0.4.1/matlab-shell-0.4.1-macos-arm64.tar.gz"
      sha256 "eb6ed99c8c0d6f3a63bc6acf148bdef2b4c29c29ad0649e2ed29fdbd1106accc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/muzijin701/matlab-shell/releases/download/v0.4.1/matlab-shell-0.4.1-linux-x86_64.tar.gz"
      sha256 "b33c4d19ae83c2a3b0f08084ffcb57ebb7c1979085f2caf8afd270d4d1dc96aa"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"msh"
    bin.install_symlink libexec/"matlab-shell"
  end

  def caveats
    <<~EOS
      Data is stored in ~/.matlab-shell/ by default (override with --data-dir <path>; inspect with msh --paths).
      Existing config.json v1 upgrades in place automatically on startup.
      MATLAB R2023b or later must be installed locally.
      If migrating from a legacy portable data/ folder, see
        https://github.com/muzijin701/matlab-shell/blob/main/docs/user-guide.en.md
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/msh --version")
    assert_match ".matlab-shell", shell_output("#{bin}/msh --paths")
    refute_predicate libexec/"data", :exist?
    refute_predicate libexec/"data", :symlink?
  end
end
