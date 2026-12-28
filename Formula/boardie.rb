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
      url "https://github.com/ubermuda/boardie/releases/download/v0.20.0/boardie-cli_0.20.0_darwin_arm64.tar.gz"
      sha256 "3c47a9062394d253b79cbad87a75e85d4f592f73d34a2a44490f76c5cdfe9f66"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.20.0/boardie-cli_0.20.0_darwin_amd64.tar.gz"
      sha256 "05e76cbc549abb1a0dc957adffb13d9e46fbcc8af072044d18f01cdc83454647"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.20.0/boardie-cli_0.20.0_linux_arm64.tar.gz"
      sha256 "45c2ee1da53108a741aa5d0516ef9d95fbbeb16a3cefd2bd0dd3932b25f18487"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.20.0/boardie-cli_0.20.0_linux_amd64.tar.gz"
      sha256 "00511932a3a960519d9f5de98b30e322faf8778feea4cab2f315f78050548191"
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
