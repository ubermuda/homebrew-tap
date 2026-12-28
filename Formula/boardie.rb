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
      url "https://github.com/ubermuda/boardie/releases/download/v0.19.1/boardie-cli_0.19.1_darwin_arm64.tar.gz"
      sha256 "995c388b0dc45fcbfb5d2060ee7da6d6ee4253c7a8e6ba797eb4b3968e255ebb"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.19.1/boardie-cli_0.19.1_darwin_amd64.tar.gz"
      sha256 "c9a69f1ca1604f80be62896d335a636827561f1c84a6dd413f00b941e65b187c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.19.1/boardie-cli_0.19.1_linux_arm64.tar.gz"
      sha256 "a935420d4be73247da2dfc8ffde83895a4d7223f1046f20862dbfadcd4290d21"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.19.1/boardie-cli_0.19.1_linux_amd64.tar.gz"
      sha256 "c10a16c2a5c56f3798c1ac51ca85df536e576a8fcb029fc6a5bf32136b351517"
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
