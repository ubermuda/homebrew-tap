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
      url "https://github.com/ubermuda/boardie/releases/download/v0.8.0/boardie-cli_0.8.0_darwin_arm64.tar.gz"
      sha256 "e87f2ae1079f464dd99727e0938c7326a50e66881eb50ecc559b0528de2c641d"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.8.0/boardie-cli_0.8.0_darwin_amd64.tar.gz"
      sha256 "64d3567b0923bd94c0e35f80475554599013393ac172b4bfa72bada969619b1f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.8.0/boardie-cli_0.8.0_linux_arm64.tar.gz"
      sha256 "16fbcad91a36a41d09ec080879c031c870823b083516d3f542afd2dab7002ae8"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.8.0/boardie-cli_0.8.0_linux_amd64.tar.gz"
      sha256 "555a33f7dab753469b73380f95f4273367e2a28fc21cf0db61aaac371bbe29eb"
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
