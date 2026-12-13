class MatlabShell < Formula
  desc "Interactive terminal MATLAB workspace (TUI)"
  homepage "https://github.com/muzijin701/matlab-shell"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/muzijin701/matlab-shell/releases/download/v0.4.0/matlab-shell-0.4.0-macos-arm64.tar.gz"
      sha256 "8a9f6009d3c28351ce83c425d0450ef2fc97abf2cb0601dbdc61bf34bf44da92"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/muzijin701/matlab-shell/releases/download/v0.4.0/matlab-shell-0.4.0-linux-x86_64.tar.gz"
      sha256 "60acf3567894e00be770b54c8a7d238a02176f9b44590d0797739aff6cd5d9e6"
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
