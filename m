From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-core: fix tests
Date: Sun, 13 Dec 2026 08:50:26 +0000
Message-ID: <601450.c7669251624@nixpkgs.nixlore.dev>
In-Reply-To: <601450@nixpkgs.nixlore.dev>
References: <601450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601450#issuecomment-7669251624
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601450 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python314Packages.cuda-core.gpuCheck --package python313Packages.cuda-core.gpuCheck`
Commit: `540a67e5bcb0e8bc798c5151ee78f7925a05bc38`

---
### `x86_64-linux`

  ✅ 2 packages built:

- python314Packages.cuda-core.gpuCheck
- python313Packages.cuda-core.gpuCheck
