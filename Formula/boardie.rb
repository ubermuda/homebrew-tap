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
      url "https://github.com/ubermuda/boardie/releases/download/v0.15.0/boardie-cli_0.15.0_darwin_arm64.tar.gz"
      sha256 "145814af33c85e71ca93709fc7cbe395d797bec96dde958f5e00d8f4fdd74de5"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.15.0/boardie-cli_0.15.0_darwin_amd64.tar.gz"
      sha256 "31096ceb640e265a64d9bebf4ed0a9e996ea0ae054ec34e949e51388f6a66f74"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.15.0/boardie-cli_0.15.0_linux_arm64.tar.gz"
      sha256 "9f804ec20dad935c3c59a96fc27701d2891ed2cfaa679017ddb4df01609316d5"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.15.0/boardie-cli_0.15.0_linux_amd64.tar.gz"
      sha256 "e4df7ffd653da8883f3587f76f0b8144684ee7d3f85964d7ce8de784b06d76b3"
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
