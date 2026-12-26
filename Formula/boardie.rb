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
      url "https://github.com/ubermuda/boardie/releases/download/v0.12.0/boardie-cli_0.12.0_darwin_arm64.tar.gz"
      sha256 "239ea7cd36b8b678d24c6ac8932dec05e71fee9300c889c34d667e0afb602f8c"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.12.0/boardie-cli_0.12.0_darwin_amd64.tar.gz"
      sha256 "f5c17b6d7f864a8508bc8366af6e457e2eff127f4fd9069c5c87936e8ebd50d2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.12.0/boardie-cli_0.12.0_linux_arm64.tar.gz"
      sha256 "c8e76b4e1fd1de8c392d3916a9951793a7841c4b16433da124247dfd83bd7244"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.12.0/boardie-cli_0.12.0_linux_amd64.tar.gz"
      sha256 "1766d8196bf94a009bda75933ca527c32233f6bdcc3cd27d90e5ec34139df83a"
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
