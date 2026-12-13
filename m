From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn-frontend: 1.34.0 -> 1.35.1
Date: Sun, 13 Dec 2026 14:25:38 +0000
Message-ID: <601860.c7674046792@nixpkgs.nixlore.dev>
In-Reply-To: <601860@nixpkgs.nixlore.dev>
References: <601860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601860#issuecomment-7674046792
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601860 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages.cudnn-frontend --package python313Packages.nvidia-cudnn-frontend --package python314Packages.nvidia-cudnn-frontend`
Commit: `568035cb43f33fe13730b5a0eac2f6121660d919`

---
### `x86_64-linux`

  ✅ 3 packages built:

- cudaPackages.cudnn-frontend
- python314Packages.nvidia-cudnn-frontend
- python313Packages.nvidia-cudnn-frontend
