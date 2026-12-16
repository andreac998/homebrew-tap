# Homebrew formula template for git-syspec (MIT License - Copyright (c) 2026 Andrea Cozzolino)
# Automatically updated on release via GoReleaser when HOMEBREW_TAP_GITHUB_TOKEN is configured.
class GitSyspec < Formula
  desc "Git-native, language-agnostic CLI extension for syncing canonical specs with code repos (1:N)"
  homepage "https://github.com/andreac998/Git-SySpec"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_darwin_arm64.tar.gz"
      sha256 "16616440d5c65e98fa0ded92f93dc9c1082031cccad0c8964a32c528020b1cf9"
    else
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_darwin_amd64.tar.gz"
      sha256 "a7d03ceb30383de9f0c0cec8e55e183b0e24a73a21dc2f0e099c8200dc9d7443"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_linux_arm64.tar.gz"
      sha256 "075fdc83fd7d18f48c289390bc8bad595e4be3ca51da2e79507688646cea640c"
    else
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_linux_amd64.tar.gz"
      sha256 "f27851cf4388ca4b5d49f248fb34d62998a0dd3e55ff3c040c54d5ec1f0ad0fe"
    end
  end

  def install
    bin.install "git-syspec"
  end

  test do
    output = shell_output("#{bin}/git-syspec version --json")
    assert_match "\"name\": \"git-syspec\"", output
    assert_match "\"version\": \"#{version}\"", output
  end
end
