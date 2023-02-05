From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.flax: mark broken
Date: Sun, 05 Feb 2023 14:16:01 +0000
Message-ID: <214758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214758
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python310Packages.flax: mark broken

* python310Packages.flax
  ERROR: No matching distribution found for orbax
  (not packaged yet)
  Full logs: https://termbin.com/19eqc

* python311Packages.flax
  error: tensorboard-2.11.0 not supported for interpreter python3.11

ping @NickCao @ndl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214758
base-commit: c2166eea486b228862f627b5dc83b2c0d92b7910
