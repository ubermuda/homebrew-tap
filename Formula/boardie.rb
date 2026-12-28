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
      url "https://github.com/ubermuda/boardie/releases/download/v0.20.1/boardie-cli_0.20.1_darwin_arm64.tar.gz"
      sha256 "092f26e68b8d88dbe2002648457a328f4d75714fc72def7f10ffb7b2fa00104f"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.20.1/boardie-cli_0.20.1_darwin_amd64.tar.gz"
      sha256 "53d85ff9a486575a5674ba1c5628af256bb74e8cfa85f1e1954a4cc99100a3c1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.20.1/boardie-cli_0.20.1_linux_arm64.tar.gz"
      sha256 "232583a02cc4ecc901b3743ed254355f5b0d85c2999be56b7e6c5796fc796e86"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.20.1/boardie-cli_0.20.1_linux_amd64.tar.gz"
      sha256 "b506a6242cb31ffe60693b0cf32547f88a514f6c4857890773e6fe1560b5c3c2"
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
