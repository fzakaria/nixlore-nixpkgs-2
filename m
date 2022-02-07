From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorch: 1.9.0 -> 1.10.2; python3Packages.torchvision: 0.11.2 -> 0.11.3
Date: Mon, 07 Feb 2022 22:26:13 +0000
Message-ID: <158185.r875317960@nixpkgs.nixlore.dev>
In-Reply-To: <158185@nixpkgs.nixlore.dev>
References: <158185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158185#pullrequestreview-875317960
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

failures look unrelated

```
https://github.com/NixOS/nixpkgs/pull/158185

3 packages marked as broken and skipped:
python39Packages.pywick python39Packages.shap python39Packages.skorch

5 packages failed to build:
python39Packages.bpycv python39Packages.pytorch-metric-learning python39Packages.qiskit python39Packages.spacy-transformers python39Packages.zcs

19 packages built:
python39Packages.boxx python39Packages.einops python39Packages.elegy python39Packages.ignite python39Packages.pyro-ppl python39Packages.pytorch python39Packages.pytorch-lightning python39Packages.pytorchWithCuda python39Packages.qiskit-machine-learning python39Packages.rising python39Packages.slicer python39Packages.stanza python39Packages.tensorboardx python39Packages.test-tube python39Packages.torchgpipe python39Packages.torchinfo python39Packages.torchvision python39Packages.treex tts
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
