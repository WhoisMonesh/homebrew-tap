class KubeForge < Formula
  desc "Lightweight Kubernetes certification simulator (CKA, CKAD, CKS, KCNA, KCSA)"
  homepage "https://github.com/WhoisMonesh/kube-forge"
  url "https://github.com/WhoisMonesh/kube-forge/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "49e20561dda334977088b83a6799731c817d19f72b1ac710bce1ac2cf7bedbeb"
  license "Apache-2.0"

  depends_on "python@3"

  def install
    libexec.install Dir["*"]
    chmod 0755, libexec/"kf"
    (bin/"kube-forge").write <<~SH
      #!/usr/bin/env bash
      exec "#{libexec}/kf" "$@"
    SH
    chmod 0755, bin/"kube-forge"
  end

  def caveats
    <<~EOS
      Full hands-on CKA/CKAD/CKS labs require Docker or OrbStack:
        brew install --cask orbstack

      Quick start:
        kube-forge doctor
        kube-forge up
        open http://localhost:8090
    EOS
  end

  test do
    assert_match "VALIDATION OK", shell_output("#{bin}/kube-forge validate")
  end
end
