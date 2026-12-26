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
      url "https://github.com/ubermuda/boardie/releases/download/v0.14.1/boardie-cli_0.14.1_darwin_arm64.tar.gz"
      sha256 "546c41f7d442e790b8775fd080f6a2222e23719825218f2406a87e1af929e054"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.14.1/boardie-cli_0.14.1_darwin_amd64.tar.gz"
      sha256 "3fb5100904bd9c201155e0a2db365f4e33e71acd4180056b1c033c52fafd4522"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.14.1/boardie-cli_0.14.1_linux_arm64.tar.gz"
      sha256 "ef0e8086730dc8560e72dfc92035a78eeb68c9ece68e6f559b59ffdd6b289795"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.14.1/boardie-cli_0.14.1_linux_amd64.tar.gz"
      sha256 "579afac5744ffaa19e263ce9a7e72a81967aff91ac6bb8bd670f7b397415bf15"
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
