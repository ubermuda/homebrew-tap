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
      url "https://github.com/ubermuda/boardie/releases/download/v0.11.0/boardie-cli_0.11.0_darwin_arm64.tar.gz"
      sha256 "dd2f1b56a073747019783d644397389fdd9ce059342b7e35648a93ee09ebfeb8"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.11.0/boardie-cli_0.11.0_darwin_amd64.tar.gz"
      sha256 "294589c0800c7757df16526b8886d9be0c0bcb13048dcddf2b2e179905efe0cb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.11.0/boardie-cli_0.11.0_linux_arm64.tar.gz"
      sha256 "de8cb424cc9db69dc9805ec881ee763e0a6c6220e6cf4c4508c058de2a17587f"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.11.0/boardie-cli_0.11.0_linux_amd64.tar.gz"
      sha256 "d99ab9ebe8e3ab00ffecce7ea9dec4cc8bcbca3dc4aaa56e70e6ae6af13fc88c"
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
