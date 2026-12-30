class KubeForge < Formula
  desc "Lightweight Kubernetes certification simulator (CKA, CKAD, CKS, KCNA, KCSA, Capstone SEV-1 — 243 tasks)"
  homepage "https://github.com/WhoisMonesh/kube-forge"
  url "https://github.com/WhoisMonesh/kube-forge/archive/refs/tags/v0.7.1.tar.gz"
  sha256 "16c20d3fbc339a75a63d12493c22a67bdaa63bf7c30ef23e1d1352274209f9be"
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
      Full hands-on CKA/CKAD/CKS/Capstone labs require Docker, OrbStack, or Apple container:
        brew install --cask orbstack

      Quick start:
        kube-forge doctor
        kube-forge up
        open http://localhost:8090

      Zero-install browser mode (WASM + Tabernetes):
        https://whoismonesh.github.io/kube-forge/
    EOS
  end

  test do
    assert_match "VALIDATION OK", shell_output("#{bin}/kube-forge validate")
  end
end
