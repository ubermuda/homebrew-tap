class Boardie < Formula
  desc "Command-line tool for Boardie, a self-hosted kanban board"
  homepage "https://github.com/ubermuda/boardie"
  license "AGPL-3.0-or-later"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.19.0/boardie-cli_0.19.0_darwin_arm64.tar.gz"
      sha256 "1258a3a96412a0912c77d290bec362f03807a79fd738cebf94f447cd62053149"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.19.0/boardie-cli_0.19.0_darwin_amd64.tar.gz"
      sha256 "5322008038c37a0b9acb6c5e2ec105501d978e8cb00f9250d19126ac60f1cb20"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.19.0/boardie-cli_0.19.0_linux_arm64.tar.gz"
      sha256 "1e9f6bb39e037aadc5f2765518512edc4f4acb12754f22caf1ecae88596bd689"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.19.0/boardie-cli_0.19.0_linux_amd64.tar.gz"
      sha256 "ba0dce4daed4751616d314df074195adf524e4dc2d543764951e79e92e894e35"
    end
  end

  def install
    bin.install "boardie"
    generate_completions_from_executable(bin/"boardie", shell_parameter_format: :cobra)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/boardie --version")
  end
end
