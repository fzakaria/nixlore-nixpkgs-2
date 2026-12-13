From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {k3s,rke2}: drop bridge-utils
Date: Sun, 13 Dec 2026 20:24:00 +0000
Message-ID: <601159.r6321998686@nixpkgs.nixlore.dev>
In-Reply-To: <601159@nixpkgs.nixlore.dev>
References: <601159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601159#pullrequestreview-6321998686
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601159 --additional-package nixosTests.k3s.all --additional-package nixosTests.rke2.all`
Commit: `205c4c24631462cf0f62cc38cca43cb0029ecee5`

---
### `x86_64-linux`

  ✅ 42 tests built:

- nixosTests.k3s.all.auto-deploy-k3s_1_37
- nixosTests.k3s.all.auto-deploy-k3s_1_35
- nixosTests.k3s.all.auto-deploy-k3s_1_36
- nixosTests.k3s.all.etcd-k3s_1_35
- nixosTests.k3s.all.configuration-k3s_1_35
- nixosTests.k3s.all.configuration-k3s_1_37
- nixosTests.k3s.all.configuration-k3s_1_36
- nixosTests.k3s.all.etcd-k3s_1_36
- nixosTests.k3s.all.etcd-k3s_1_37
- nixosTests.k3s.all.image-upgrade-k3s_1_35
- nixosTests.k3s.all.image-upgrade-k3s_1_36
- nixosTests.k3s.all.image-upgrade-k3s_1_37
- nixosTests.k3s.all.single-node-k3s_1_35
- nixosTests.k3s.all.single-node-k3s_1_36
- nixosTests.k3s.all.single-node-k3s_1_37
- nixosTests.rke2.all.auto-deploy-rke2_1_34
- nixosTests.k3s.all.multi-node-k3s_1_35
- nixosTests.k3s.all.multi-node-k3s_1_36
- nixosTests.rke2.all.auto-deploy-rke2_1_35
- nixosTests.rke2.all.auto-deploy-rke2_1_36
- nixosTests.rke2.all.auto-deploy-rke2_1_37
- nixosTests.k3s.all.multi-node-k3s_1_37
- nixosTests.rke2.all.configuration-rke2_1_34
- nixosTests.rke2.all.configuration-rke2_1_35
- nixosTests.rke2.all.configuration-rke2_1_36
- nixosTests.rke2.all.configuration-rke2_1_37
- nixosTests.rke2.all.etcd-rke2_1_36
- nixosTests.rke2.all.etcd-rke2_1_34
- nixosTests.rke2.all.etcd-rke2_1_35
- nixosTests.rke2.all.etcd-rke2_1_37
- nixosTests.rke2.all.image-upgrade-rke2_1_35
- nixosTests.rke2.all.image-upgrade-rke2_1_37
- nixosTests.rke2.all.multi-node-rke2_1_34
- nixosTests.rke2.all.multi-node-rke2_1_37
- nixosTests.rke2.all.image-upgrade-rke2_1_34
- nixosTests.rke2.all.image-upgrade-rke2_1_36
- nixosTests.rke2.all.multi-node-rke2_1_35
- nixosTests.rke2.all.multi-node-rke2_1_36
- nixosTests.rke2.all.single-node-rke2_1_34
- nixosTests.rke2.all.single-node-rke2_1_37
- nixosTests.rke2.all.single-node-rke2_1_35
- nixosTests.rke2.all.single-node-rke2_1_36

  ✅ 7 packages built:

- k3s (k3s_1_36)
- k3s_1_35
- k3s_1_37
- rke2 (rke2_1_36, rke2_stable)
- rke2_1_34
- rke2_1_35
- rke2_1_37 (rke2_latest)

Reviewed-by: rorosen <rorosen@users.noreply.github.com>
