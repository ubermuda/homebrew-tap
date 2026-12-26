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
      url "https://github.com/ubermuda/boardie/releases/download/v0.10.0/boardie-cli_0.10.0_darwin_arm64.tar.gz"
      sha256 "1f4b1ce1f4d45005d65058eb0d326895467ee377770caea1015b2f7abb21b6f0"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.10.0/boardie-cli_0.10.0_darwin_amd64.tar.gz"
      sha256 "d4ec9c55ca75ad34884842ba57c60f58161efe434d9120719b462c2ab13b1402"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.10.0/boardie-cli_0.10.0_linux_arm64.tar.gz"
      sha256 "ac4d9f1ad80cdcd7d487746278c018c331497dfc61de1db864e7c35364a04700"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.10.0/boardie-cli_0.10.0_linux_amd64.tar.gz"
      sha256 "5fbef46c0af245c9a90d5003b26cead897668678c40828d1558ad86845bbefb2"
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
