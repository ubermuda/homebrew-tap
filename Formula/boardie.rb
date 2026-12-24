class Boardie < Formula
  desc "Command-line tool for Boardie, a self-hosted kanban board"
  homepage "https://github.com/ubermuda/boardie"
  version "0.1.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v#{version}/boardie-cli_#{version}_darwin_arm64.tar.gz"
      sha256 "a0948c1e8c1fe4589de52732535dcd7d21e4f8e0ff98961f3e43a1a1fc65bbad"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v#{version}/boardie-cli_#{version}_darwin_amd64.tar.gz"
      sha256 "4648809f57a0cf0f943e766fbd794ddf7d3a571d3fe21fef8d20076645a9be58"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v#{version}/boardie-cli_#{version}_linux_arm64.tar.gz"
      sha256 "2f2f37d1a15c00bcc90319366cfca0f3cdd42edd7c27d3bdfad1f44b886a55d4"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v#{version}/boardie-cli_#{version}_linux_amd64.tar.gz"
      sha256 "5d630f8224536a54989d4d2a9a8b94d400bab423c6fe42d8e065fa196ed5d0ea"
    end
  end

  livecheck do
    url "https://github.com/ubermuda/boardie"
    strategy :github_latest
  end

  def install
    bin.install "boardie"
    generate_completions_from_executable(bin/"boardie", shell_parameter_format: :cobra)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/boardie --version")
  end
end
