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
      url "https://github.com/ubermuda/boardie/releases/download/v0.24.0/boardie-cli_0.24.0_darwin_arm64.tar.gz"
      sha256 "71b3794c5c2e3fbc0e5deda5b22c352cb9c2c5a0750ee70fe59384222a7c722b"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.24.0/boardie-cli_0.24.0_darwin_amd64.tar.gz"
      sha256 "d158de5214f4202c47dcb127c7923d68d175cc08a4eeb1a78d79c30bf12aadd2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.24.0/boardie-cli_0.24.0_linux_arm64.tar.gz"
      sha256 "44e21750b828df8fdedb32ec61120e6e3624ba688b876a02d6c87bf92fc44b5b"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.24.0/boardie-cli_0.24.0_linux_amd64.tar.gz"
      sha256 "58a1e61a9951839784122fa8fbd73e5610e56fbe7710d6f11818b6c4f4407339"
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
