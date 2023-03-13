From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: increase compatiblity range (to linux 6.2)
Date: Mon, 13 Mar 2023 12:24:23 +0000
Message-ID: <220882.c1466051295@nixpkgs.nixlore.dev>
In-Reply-To: <220882@nixpkgs.nixlore.dev>
References: <220882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220882#issuecomment-1466051295
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Those are aarch64 specific symbols.
> 
> So we probably should only increase max kernel version for `x86_64-linux` and leave `aarch64-linux` as-is.

Agreed.
