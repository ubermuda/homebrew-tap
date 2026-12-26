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
      url "https://github.com/ubermuda/boardie/releases/download/v0.9.0/boardie-cli_0.9.0_darwin_arm64.tar.gz"
      sha256 "7468796db65ff504df6e1544102917edd1051d886ffad967e22b0b3f005f7d4e"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.9.0/boardie-cli_0.9.0_darwin_amd64.tar.gz"
      sha256 "0a98bfd77aff75d517e5f2a6f0a8b669397b10e926bef696f6b8349cdc150d57"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.9.0/boardie-cli_0.9.0_linux_arm64.tar.gz"
      sha256 "fa023db9716a88c868d93497e8d7f29c32db2a4b434b04e9ec42ddb25ef98617"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.9.0/boardie-cli_0.9.0_linux_amd64.tar.gz"
      sha256 "8a1b676119cb0138ebd7dacdaba19f898c3d1221fcc57db9fc204a81dbf1b229"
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
