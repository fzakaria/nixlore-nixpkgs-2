From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rke2: update all packages
Date: Sun, 13 Dec 2026 18:55:08 +0000
Message-ID: <601916.c7678255005@nixpkgs.nixlore.dev>
In-Reply-To: <601916@nixpkgs.nixlore.dev>
References: <601916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601916#issuecomment-7678255005
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601916 --additional-package nixosTests.rke2.all --additional-package nixosTests.k3s.multi-node`
Commit: `d0278c32eb4ba8e5e15e1898d412bcb01174f5ad`

---
### `x86_64-linux`

  ⏩ 1 package present in ofBorg's evaluation, but not found in the checkout:

- rke2_1_34

  ✅ 21 tests built:

- nixosTests.rke2.all.auto-deploy-rke2_1_35
- nixosTests.rke2.all.auto-deploy-rke2_1_36
- nixosTests.rke2.all.auto-deploy-rke2_1_37
- nixosTests.rke2.all.configuration-rke2_1_35
- nixosTests.k3s.multi-node.k3s_1_35
- nixosTests.k3s.multi-node.k3s_1_37
- nixosTests.k3s.multi-node.k3s_1_36
- nixosTests.rke2.all.configuration-rke2_1_36
- nixosTests.rke2.all.configuration-rke2_1_37
- nixosTests.rke2.all.etcd-rke2_1_35
- nixosTests.rke2.all.etcd-rke2_1_36
- nixosTests.rke2.all.etcd-rke2_1_37
- nixosTests.rke2.all.image-upgrade-rke2_1_35
- nixosTests.rke2.all.image-upgrade-rke2_1_36
- nixosTests.rke2.all.image-upgrade-rke2_1_37
- nixosTests.rke2.all.multi-node-rke2_1_35
- nixosTests.rke2.all.single-node-rke2_1_35
- nixosTests.rke2.all.single-node-rke2_1_36
- nixosTests.rke2.all.multi-node-rke2_1_36
- nixosTests.rke2.all.multi-node-rke2_1_37
- nixosTests.rke2.all.single-node-rke2_1_37

  ✅ 3 packages built:

- rke2_1_35
- rke2 (rke2_1_36, rke2_stable)
- rke2_1_37 (rke2_latest)
