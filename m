From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/76] staging-next 2023-05-16
Date: Tue, 16 May 2023 13:38:10 +0000
Message-ID: <232237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232237
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [23.05 schedule](https://github.com/NixOS/nixpkgs/issues/223562), breaking changes aren't allowed anymore (except desktop environments).  This should be the last time when we pull the `staging` branch in a way that reaches 23.05.

##### Helpful links

- workflow docs: https://nixos.org/manual/nixpkgs/unstable/#submitting-changes-commit-policy
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-small/tested
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next
  https://hydra.nixos.org/jobset/nixos/staging-next-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/231026
- - - 
##### Mass breakages
(will be edited based on progress)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/232237
base-commit: 9c82602247a58de900df71fdcc0cfdae2bf29189
