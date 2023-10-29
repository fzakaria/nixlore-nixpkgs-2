From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps: Backport the CVE-2023-4016 fix
Date: Sun, 29 Oct 2023 23:47:24 +0000
Message-ID: <256150.r1703083194@nixpkgs.nixlore.dev>
In-Reply-To: <256150@nixpkgs.nixlore.dev>
References: <256150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256150#pullrequestreview-1703083194
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Patch LGTM.

Builds happily, nixos x86_64. `pkgsStatic`, `pkgsMusl`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants build happily.

Reviewed-by: risicle <risicle@users.noreply.github.com>
