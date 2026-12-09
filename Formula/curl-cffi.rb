class CurlCffi < Formula
  include Language::Python::Virtualenv

  desc "HTTP client CLI with browser impersonation support"
  homepage "https://github.com/lexiforest/curl_cffi"
  version "0.17.1"
  license "MIT"

  depends_on "certifi" => :no_linkage
  depends_on "cffi" => :no_linkage
  depends_on "python3"

  on_macos do
    on_arm do
      url "https://files.pythonhosted.org/packages/b7/09/f1ca35bf6b023a07c87392c766dbb031b0f97634574cac14048f407dfec8/curl_cffi-0.17.1-cp310-abi3-macosx_11_0_arm64.whl"
      sha256 "0750e2108a9feb614ebeaadba304b864b7cc89a24dcccd1bafd61e6205c02805"
    end
    on_intel do
      url "https://files.pythonhosted.org/packages/e7/5d/9a76b004dc00a7fbcf14f62afa4b86591f1058b5d842128b669dbc869132/curl_cffi-0.17.1-cp310-abi3-macosx_10_9_x86_64.whl"
      sha256 "87f266ac4c7280a0f470309f22c83117ec6bab2f1b54c3bf328d8966f7be250c"
    end
  end

  on_linux do
    on_arm do
      url "https://files.pythonhosted.org/packages/23/e1/b23498941ccf621699b7966e8b0b856cd125df5e9462ac184b74976f1673/curl_cffi-0.17.1-cp310-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.whl"
      sha256 "e968f45cdd11735b44fff161f2e9ed4b91d1a4b0e195d6de558bc9d6287e788d"
    end
    on_intel do
      url "https://files.pythonhosted.org/packages/cc/08/e381c2b9883fa1416ef440a44b39f38363b7d2888311f95591394b2c61b5/curl_cffi-0.17.1-cp310-abi3-manylinux2014_x86_64.manylinux_2_17_x86_64.whl"
      sha256 "1772943383feef3e9d3234c0f7955a7a03de8ccf4b9d765a61d03fa3918bd232"
    end
  end

  pypi_packages package_name:     "",
                exclude_packages: %w[certifi cffi]

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/16/fc/cee2c45553c9a9bf77d8b0c391560c556d7ed756b1f0bb35eb5d48db09ea/markdown_it_py-4.3.0.tar.gz"
    sha256 "91a58fa5b72c71a40cf7177250fd767480d7a2bb3ac426ccfb76fb90305fdaaa"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/d6/54/cfe61301667036ec958cb99bd3efefba235e65cdeb9c84d24a8293ba1d90/mdurl-0.1.2.tar.gz"
    sha256 "bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/49/2e/ced460408999b33da6b31b0021b0f37d329e202d4169aeb164493778f25b/pygments-2.21.0.tar.gz"
    sha256 "610ca751c9bc2492b38eb9a38a7fbc93edbbb2d7182edaf34e66ae493dee5c8c"
  end

  resource "rich" do
    url "https://files.pythonhosted.org/packages/c0/8f/0722ca900cc807c13a6a0c696dacf35430f72e0ec571c4275d2371fca3e9/rich-15.0.0.tar.gz"
    sha256 "edd07a4824c6b40189fb7ac9bc4c52536e9780fbbfbddf6f1e2502c31b068c36"
  end

  def install
    venv = virtualenv_create(libexec, "python3")
    venv.pip_install resources

    # Homebrew caches downloads with a hash prefix that pip rejects for wheels.
    wheel = buildpath/cached_download.basename.to_s.sub(/^[0-9a-f]{64}--/, "")
    cp cached_download, wheel
    venv.pip_install_and_link wheel, build_isolation: false
  end

  test do
    assert_match "curl-cffi", shell_output("#{bin}/curl-cffi --help")
  end
end
