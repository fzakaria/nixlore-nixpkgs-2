From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 7.2.1
Date: Fri, 07 Apr 2023 08:45:08 +0000
Message-ID: <224976.c1500079814@nixpkgs.nixlore.dev>
In-Reply-To: <224976@nixpkgs.nixlore.dev>
References: <224976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224976#issuecomment-1500079814
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting the following error on both 7.2.{0,1} on nixpkgs-unstable on Guix:
> 
> ```
> qemu-system-x86_64: symbol lookup error: /nix/store/0zcwhj24c06a6wjp8r4ry4k0rvkzyrib-harfbuzz-7.0.1/lib/libharfbuzz.so.0: undefined symbol: FT_Get_Transform
> ```

If you're getting it on 7.2.0 as well it's not related to this PR.  Could you please open an issue?
