From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: apply CVE patches
Date: Tue, 14 Dec 2021 23:27:54 +0000
Message-ID: <150742.c994135795@nixpkgs.nixlore.dev>
In-Reply-To: <150742@nixpkgs.nixlore.dev>
References: <150742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150742#issuecomment-994135795
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`abiCompat` 1.18 isn't in use in NixPkgs, but I see 1.19 still set by amdgpu-pro (assuming that module still works).
