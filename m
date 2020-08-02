From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github/workflows/editorconfig.yml: separate fetch and check steps
Date: Sun, 02 Aug 2020 22:20:26 +0000
Message-ID: <94575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94575
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separate steps should be easier to read.

Also rename the tool to match what we have packaged.
```
/nix/store/bnlc49ibgdy904mlpv67h3x6jnf17xz7-editorconfig-checker-2.1.0/bin/editorconfig-checker
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94575
base-commit: 8ae7f8c35998a857f57512ecb7f0fa318ca88463
