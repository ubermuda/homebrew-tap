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
      url "https://github.com/ubermuda/boardie/releases/download/v0.12.1/boardie-cli_0.12.1_darwin_arm64.tar.gz"
      sha256 "c49c9da1110777239c5e1891d938a5320293b9661f8ac413c8fcad644e5fadcd"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.12.1/boardie-cli_0.12.1_darwin_amd64.tar.gz"
      sha256 "d32ee7716d11c16a20abae12b8ce9ece8ee73b0511e611da8563cf210c53c1f5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.12.1/boardie-cli_0.12.1_linux_arm64.tar.gz"
      sha256 "1cf73917aa747819e9ab0a17e72cccff0f6f36db815f5a6ff3db9cb284d78014"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.12.1/boardie-cli_0.12.1_linux_amd64.tar.gz"
      sha256 "1430eb01998a212da08af1f1c1f32078f55bf96e6b35d3ead43a3f2f5bcd7695"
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
