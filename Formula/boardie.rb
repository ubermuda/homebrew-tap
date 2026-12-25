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
      url "https://github.com/ubermuda/boardie/releases/download/v0.7.2/boardie-cli_0.7.2_darwin_arm64.tar.gz"
      sha256 "b2a87147226c19580c0c01c9b07b33e16a27e62707e03b819f998fae2144ed71"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.7.2/boardie-cli_0.7.2_darwin_amd64.tar.gz"
      sha256 "b342f5e6b79e0338930bb1b72210fc9c398420558ab589b21d9c2e06a55dad81"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.7.2/boardie-cli_0.7.2_linux_arm64.tar.gz"
      sha256 "9090434af51479aef30d6890c3547894e3d1adc8c5a4101f06c10ba0a39a523e"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.7.2/boardie-cli_0.7.2_linux_amd64.tar.gz"
      sha256 "bbf583d92723477bf043892f6ceb62e5dc0ec69a04fe5283b944c7c027f14cae"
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
