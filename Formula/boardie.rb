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
      url "https://github.com/ubermuda/boardie/releases/download/v0.3.0/boardie-cli_0.3.0_darwin_arm64.tar.gz"
      sha256 "6ab5a51895e3d0736bd3296fc42a632d039defa8b0db02ba522feebba823f39a"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.3.0/boardie-cli_0.3.0_darwin_amd64.tar.gz"
      sha256 "dd69a327d3283cb2ff0a7c13675378bdfb976c3701d2e385b18eea6a984837bd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.3.0/boardie-cli_0.3.0_linux_arm64.tar.gz"
      sha256 "edf7e08aabbf3f0aaed70da2be29422ee767c03ccb6872aae42b1572ee27bd00"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.3.0/boardie-cli_0.3.0_linux_amd64.tar.gz"
      sha256 "3a38046c83d74e6bcfa2236455ccf895c73cd1a4cad59ceaa756f2d12099b466"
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
