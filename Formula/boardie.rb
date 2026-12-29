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
      url "https://github.com/ubermuda/boardie/releases/download/v0.23.0/boardie-cli_0.23.0_darwin_arm64.tar.gz"
      sha256 "477506b5c07d09f8a347a98c920475b58bd95d7c727608673d3cfa17d09271bb"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.23.0/boardie-cli_0.23.0_darwin_amd64.tar.gz"
      sha256 "0edcbe5bab293533fa4df61d86ce357574a97fc9084d2c1fdf4fb346f0468366"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.23.0/boardie-cli_0.23.0_linux_arm64.tar.gz"
      sha256 "c24fecd4a675532099d3a7bdd9b7df6675a9768391f260334d6b9b74dc595028"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.23.0/boardie-cli_0.23.0_linux_amd64.tar.gz"
      sha256 "1f207c921a32388f0755d74ee434cee0444d4320f8c8e69c4d04cb06c1595842"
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
