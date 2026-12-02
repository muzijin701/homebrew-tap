class MatlabShell < Formula
  desc "Interactive terminal MATLAB workspace (TUI)"
  homepage "https://github.com/muzijin701/matlab-shell"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/muzijin701/matlab-shell/releases/download/v0.3.0/matlab-shell-0.3.0-macos-arm64.tar.gz"
      sha256 "4b68c63e0467b463c9bb285182b87b4015bc3e98e56ce6c182f58eb91b531886"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/muzijin701/matlab-shell/releases/download/v0.3.0/matlab-shell-0.3.0-linux-x86_64.tar.gz"
      sha256 "2b918b35a470d458cd4c5bbbca80ee1c77f7cdeba13cb7adb20e40ee74884996"
    end
  end

  def install
    rm_rf "data"
    libexec.install Dir["*"]
    bin.install_symlink libexec/"msh"
    bin.install_symlink libexec/"matlab-shell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/msh --version")
  end
end
