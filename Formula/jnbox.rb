class Jnbox < Formula
  desc "AI Agent workflow configuration and validation with jnbox"
  homepage "https://liangyouyiji.com/help/jnbox-install"
  version "7.0.5"

  on_macos do
    on_arm do
      url "https://github.com/liangyouyiji-dev/jnbox/releases/download/v7.0.5/jnbox_7.0.5_darwin_arm64.tar.gz"
      sha256 "3b57aca319c3399de994cf3e1386942e39b7ac702ab713223526da135c467682"
    end

    on_intel do
      url "https://github.com/liangyouyiji-dev/jnbox/releases/download/v7.0.5/jnbox_7.0.5_darwin_amd64.tar.gz"
      sha256 "22d226d5d52c2c15b5d50c2940877c9325f925c5fddefc76c68e6d8f08bc6b9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/liangyouyiji-dev/jnbox/releases/download/v7.0.5/jnbox_7.0.5_linux_arm64.tar.gz"
      sha256 "68da6b90659b809b9d2995c1a04e5708c3c127a3702fd78d87c2c57450b863bd"
    end

    on_intel do
      url "https://github.com/liangyouyiji-dev/jnbox/releases/download/v7.0.5/jnbox_7.0.5_linux_amd64.tar.gz"
      sha256 "34fa7c8325cfb511afecd2ac3859b2d561b7d31f11b089f3362baede1509baa1"
    end
  end

  def install
    libexec.install "jnbox"
    (libexec/".jnbox-install-channel").write "homebrew\n"
    bin.install_symlink libexec/"jnbox"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/jnbox version --short --format raw").strip
  end
end
