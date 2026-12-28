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
      url "https://github.com/ubermuda/boardie/releases/download/v0.21.1/boardie-cli_0.21.1_darwin_arm64.tar.gz"
      sha256 "f38a89fc32d79ffb512487fdeb9b889ae94269c9331e6f9889d89a4c2e6624bb"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.21.1/boardie-cli_0.21.1_darwin_amd64.tar.gz"
      sha256 "1312255f68ef643aea1b2f1173d712782125a3787e26a9b4bd55a4af11920697"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.21.1/boardie-cli_0.21.1_linux_arm64.tar.gz"
      sha256 "1496f787cc6acdd023ee66028d34ff9d876a7f21214b3faf5d3c46fb369765b4"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.21.1/boardie-cli_0.21.1_linux_amd64.tar.gz"
      sha256 "ea8045cab538b43a13ba2321303fb31faf1d0694b593357a2a7eaed76955b9d1"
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
