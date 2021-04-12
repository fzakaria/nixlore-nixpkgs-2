From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.20.5 -> 1.21.0
Date: Mon, 12 Apr 2021 20:19:21 +0000
Message-ID: <119030.r633930833@nixpkgs.nixlore.dev>
In-Reply-To: <119030@nixpkgs.nixlore.dev>
References: <119030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119030#pullrequestreview-633930833
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds via ``nix-review`` on x86-64-linux:
```
2 packages built:
kubectl kubernetes

[nix-shell:~/.cache/nixpkgs-review/pr-119030-2]$ kubelet --version
Kubernetes v1.21.0
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
