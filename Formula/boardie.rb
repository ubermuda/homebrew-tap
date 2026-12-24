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
      url "https://github.com/ubermuda/boardie/releases/download/v0.1.0/boardie-cli_0.1.0_darwin_arm64.tar.gz"
      sha256 "ebd7f6a5414b5a590ec49131b99b35aba622c41d06f96dd8d01c38e0814e53a2"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.1.0/boardie-cli_0.1.0_darwin_amd64.tar.gz"
      sha256 "b8d059f6ff4293f7f34ee76e7c7df437c155ad60cd13df04e6c5f6491c5236ac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.1.0/boardie-cli_0.1.0_linux_arm64.tar.gz"
      sha256 "6b422d335687007c624b6438a19e89d12130dd68094dad3311bef322b18aacab"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.1.0/boardie-cli_0.1.0_linux_amd64.tar.gz"
      sha256 "b993cc6b71eefb476327ca653060493eb4e867b675b13cb5e830fbfb5e138406"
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
