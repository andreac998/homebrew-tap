# Homebrew formula template for git-syspec (MIT License - Copyright (c) 2026 Andrea Cozzolino)
# Automatically updated on release via GoReleaser when HOMEBREW_TAP_GITHUB_TOKEN is configured.
class GitSyspec < Formula
  desc "Git-native, language-agnostic CLI extension for syncing canonical specs with code repos (1:N)"
  homepage "https://github.com/andreac998/Git-SySpec"
  version "1.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_darwin_arm64.tar.gz"
      sha256 "f0ab9fbbaec06edac4ea3d4a8b942bd9a67476f7e66e0281992850eaa569d6d6"
    else
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_darwin_amd64.tar.gz"
      sha256 "a6e9cce09a56f87530478fac80a8ebce4e7c7ebacf6c637bd1624dc2e07d3b9b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_linux_arm64.tar.gz"
      sha256 "5b9554d7620f35999d6cb1fbdc1bcd6e58a61ff02c6b0925e7acf0dfb16880dc"
    else
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_linux_amd64.tar.gz"
      sha256 "f4685116f2518333c4e5348f97efd632c7d4728d4c3e7c3f60580e2afc3d6e84"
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
