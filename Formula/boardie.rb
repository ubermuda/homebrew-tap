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
      url "https://github.com/ubermuda/boardie/releases/download/v0.7.1/boardie-cli_0.7.1_darwin_arm64.tar.gz"
      sha256 "0dc08a27ea3a3fcf1e18009c7f09575d3e7256f2940e62a3c1b774f076edb26b"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.7.1/boardie-cli_0.7.1_darwin_amd64.tar.gz"
      sha256 "a76d1550b9f880e033870b464ff1b30d779b60dff95f46cbcbff95e4a1c40842"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.7.1/boardie-cli_0.7.1_linux_arm64.tar.gz"
      sha256 "7712fe633f7df2b1fdfecc789f0f618a15de485e75e793e025e0dd4304bc0e54"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.7.1/boardie-cli_0.7.1_linux_amd64.tar.gz"
      sha256 "b3e84ee0ccf8653ded4fb095054ede90c0cd309d2679a2c9dab4e9f19c95ed6b"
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
