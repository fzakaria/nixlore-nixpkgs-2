From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/55] staging-next-23.05 iteration 3 - 2023-07-13
Date: Thu, 13 Jul 2023 13:40:55 +0000
Message-ID: <243275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243275
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- workflow docs: https://nixos.org/manual/nixpkgs/stable/#submitting-changes-stable-release-branches
- important job: https://hydra.nixos.org/job/nixpkgs/staging-next-23.05/unstable#tabs-constituents
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next-23.05
  https://hydra.nixos.org/jobset/nixos/staging-next-23.05-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next-23.05 PR: https://github.com/NixOS/nixpkgs/pull/239910
- - - 
##### Significant breakages
(will be edited based on progress)
- [x] `libwebp` update fallout (maybe not that significant, though)
  https://github.com/NixOS/nixpkgs/pull/240893#issuecomment-1635347507

---
GitHub: https://github.com/NixOS/nixpkgs/pull/243275
base-commit: f64b9738da8e86195766147e9752c67fccee006c
