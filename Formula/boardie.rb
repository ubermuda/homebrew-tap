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
      url "https://github.com/ubermuda/boardie/releases/download/v0.13.0/boardie-cli_0.13.0_darwin_arm64.tar.gz"
      sha256 "8770a1d2ba530c4e770362ceaccbc980a863d6b0e427bb9ec8474acab274379b"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.13.0/boardie-cli_0.13.0_darwin_amd64.tar.gz"
      sha256 "38ca5923c3e0975805547bd7b54ce8d884ff26ad83a76ffee17d216a3e233341"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.13.0/boardie-cli_0.13.0_linux_arm64.tar.gz"
      sha256 "6ddf84d4e2a12cf7af3b2628672b044927fb40d22e1782adb230e3d5ce0140d2"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.13.0/boardie-cli_0.13.0_linux_amd64.tar.gz"
      sha256 "1150329d6e5e9ac1a12bd9791ea2969d566acb349e547bc0c87145e0ffed9f89"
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
