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
      url "https://github.com/ubermuda/boardie/releases/download/v0.22.0/boardie-cli_0.22.0_darwin_arm64.tar.gz"
      sha256 "d6571023db7ca4d6126a120adc658e65ddfce59dbf5ed6e252c3cace50602592"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.22.0/boardie-cli_0.22.0_darwin_amd64.tar.gz"
      sha256 "b66915a0fdf2487796aeb684a7d400298638b1b71d20c937b8aa8952b07658a5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.22.0/boardie-cli_0.22.0_linux_arm64.tar.gz"
      sha256 "0495a8f893b5663760c5dc43f5c0f328ea6ef7ec53b3cc557788df78a7d9a1c1"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.22.0/boardie-cli_0.22.0_linux_amd64.tar.gz"
      sha256 "e0443a9fb869864b19fbbde9e054ed625b0167dad8cf086a24695a2aa74adfea"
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
