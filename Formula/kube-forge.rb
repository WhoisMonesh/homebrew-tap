class KubeForge < Formula
  desc "Lightweight Kubernetes certification simulator (CKA, CKAD, CKS, KCNA, KCSA, Capstone SEV-1 — 248 tasks)"
  homepage "https://github.com/WhoisMonesh/kube-forge"
  url "https://github.com/WhoisMonesh/kube-forge/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "0019a4f85eefc9c1232f52d71dbf72a4d1473b8f998c83be687788fe00476baf"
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
      Full hands-on CKA/CKAD/CKS/Capstone labs require Docker, OrbStack, Colima, or Apple container:
        brew install --cask orbstack

      Quick start:
        kube-forge doctor
        kube-forge up
        open http://localhost:8090

      Optional one-click browser updater (kube-forge://update):
        kube-forge setup-updater

      Zero-install browser mode (WASM + Tabernetes):
        https://whoismonesh.github.io/kube-forge/
    EOS
  end

  test do
    assert_match "VALIDATION OK", shell_output("#{bin}/kube-forge validate")
  end
end
