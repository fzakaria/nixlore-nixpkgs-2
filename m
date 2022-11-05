From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2022-11-05
Date: Sat, 05 Nov 2022 16:35:59 +0000
Message-ID: <199725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199725
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- workflow docs: https://nixos.org/manual/nixpkgs/unstable/#submitting-changes-commit-policy
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-small/tested
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next
  https://hydra.nixos.org/jobset/nixos/staging-next-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/198236

Note: this is the last `staging-next` that will be in 22.11 and at the same time can contain breaking changes (but DEs have exception).  You can see this in the schedule: https://github.com/NixOS/nixpkgs/issues/193585
EDIT: note that another `staging-next` *without* breaking changes is planned afterwards.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199725
base-commit: b73781c9893215ff33a7a372976a45ba8528086c
