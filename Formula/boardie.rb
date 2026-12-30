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
      url "https://github.com/ubermuda/boardie/releases/download/v0.25.0/boardie-cli_0.25.0_darwin_arm64.tar.gz"
      sha256 "b07863bc6cca74642069ff51fc9be8bfeed600c3be7380d2ff72063925498f37"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.25.0/boardie-cli_0.25.0_darwin_amd64.tar.gz"
      sha256 "ab5c8c92e6ec5166f8ebf652f0933606504f719993e8213e09caed56edeb82ac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.25.0/boardie-cli_0.25.0_linux_arm64.tar.gz"
      sha256 "cedcfab5c921ada81265237e197abff8a4e9d668e978056b393755cd6b40f56d"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.25.0/boardie-cli_0.25.0_linux_amd64.tar.gz"
      sha256 "b519dc01a9611b885f5ee9bdd9d0007e0c327b72268c8816e2957156650f061e"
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
