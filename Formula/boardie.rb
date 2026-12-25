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
      url "https://github.com/ubermuda/boardie/releases/download/v0.6.0/boardie-cli_0.6.0_darwin_arm64.tar.gz"
      sha256 "32d3cf5ed64008d7c0b76aeac2960fa7f4e4c5b81f84a8cb2e7fd7dc1acc9b06"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.6.0/boardie-cli_0.6.0_darwin_amd64.tar.gz"
      sha256 "817acafc562026a6aaf53bbac665352917d8f5d35daf4b57ad373433ac8b5b64"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.6.0/boardie-cli_0.6.0_linux_arm64.tar.gz"
      sha256 "0db839811a80a8e324a1d7dc6dc699f7df498d3d8fcb084fe97a1eff477af3c8"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.6.0/boardie-cli_0.6.0_linux_amd64.tar.gz"
      sha256 "2bf03ff7545961fa94fd43ba41e6680b0990859df916c05f1962a5375895fdb6"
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
