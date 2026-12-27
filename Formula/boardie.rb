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
      url "https://github.com/ubermuda/boardie/releases/download/v0.18.0/boardie-cli_0.18.0_darwin_arm64.tar.gz"
      sha256 "64bbdbcb48a01feeb481f13f1b8d299037d91bca48070f1ee6552fe39fb86872"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.18.0/boardie-cli_0.18.0_darwin_amd64.tar.gz"
      sha256 "17dbb2a4e15ca737208ec417fc9f51fd6912162d7ca212b2a9819c0b2b2c4876"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.18.0/boardie-cli_0.18.0_linux_arm64.tar.gz"
      sha256 "5d54cfa599db419f6b0d1552174fe3eac9c5715b1a8eb977b1659900dcd34a6f"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.18.0/boardie-cli_0.18.0_linux_amd64.tar.gz"
      sha256 "a78d1d4a2f84785b09bb4958476f5a5e2ef0e05f560cbb65766484f28cea5d20"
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
