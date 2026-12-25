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
      url "https://github.com/ubermuda/boardie/releases/download/v0.4.0/boardie-cli_0.4.0_darwin_arm64.tar.gz"
      sha256 "d11f0e52da7b923cab607da12af0ffd7c37ad0ee0e420488dd627f069287919f"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.4.0/boardie-cli_0.4.0_darwin_amd64.tar.gz"
      sha256 "aaa2ed88a2135ee4228a50ee5d66fc43eeb782ac685f75327e846817a51939ae"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.4.0/boardie-cli_0.4.0_linux_arm64.tar.gz"
      sha256 "447cccfc690d5a34fa9fee98bb3bc74312ad95b85a9d98f4187a44e50768b082"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.4.0/boardie-cli_0.4.0_linux_amd64.tar.gz"
      sha256 "fe08d637787506bfb0a66806675bbdfba7cd62034918481e59ae0cd213c8c1d1"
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
