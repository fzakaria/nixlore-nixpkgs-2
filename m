From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Sun, 13 Dec 2026 22:11:31 +0000
Message-ID: <598551.c7681401806@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#issuecomment-7681401806
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 598551`
Commit: [`462700400d1c5269293e0ced4efab819e330a917`](https://github.com/NixOS/nixpkgs/commit/462700400d1c5269293e0ced4efab819e330a917) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/462700400d1c5269293e0ced4efab819e330a917..pull/598551/head))
Merge: [`0d83c5dc4f992d9fdd9f4d555e188e1eebc6968e`](https://github.com/NixOS/nixpkgs/commit/0d83c5dc4f992d9fdd9f4d555e188e1eebc6968e)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/47771135611/attempts/12

---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- python313Packages.trailbase
- python314Packages.trailbase
- styluslabs-write
- trailbase
- vkd3d-proton

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- python313Packages.trailbase
- python314Packages.trailbase
- styluslabs-write
- trailbase

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- python313Packages.trailbase
- python314Packages.trailbase
- trailbase
