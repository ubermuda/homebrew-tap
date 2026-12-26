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
      url "https://github.com/ubermuda/boardie/releases/download/v0.14.0/boardie-cli_0.14.0_darwin_arm64.tar.gz"
      sha256 "90cdc698d75ce26c47bd170e39cf896671c9bb763c23e3ada1301b69beb0eba8"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.14.0/boardie-cli_0.14.0_darwin_amd64.tar.gz"
      sha256 "925879298e6a54daa9c916c073df0a673b05ea85e702ebfdf8a5879a30d4e99d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.14.0/boardie-cli_0.14.0_linux_arm64.tar.gz"
      sha256 "baa952b52136246497d22a4979d7aa74a6d83383af711e865cd56f21b061faf2"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.14.0/boardie-cli_0.14.0_linux_amd64.tar.gz"
      sha256 "57bf812de662336d80aaa0b02474415f30995515719210e879e486f69e6acdc7"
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
