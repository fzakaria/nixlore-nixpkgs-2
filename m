From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Tue, 02 Nov 2021 17:09:41 +0000
Message-ID: <144197.c957955116@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-957955116
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried running `nixpkgs-review pr 144197` on Darwin (both x86_64 and aarch64), but I’m getting a merge conflict (I think due to [81640c0](https://github.com/NixOS/nixpkgs/commit/81640c0d8cbc719c079dca6f24c420f1cfea9c82), which updated these files).
> 
> ```
> Auto-merging nixos/doc/manual/release-notes/rl-2111.section.md
> CONFLICT (content): Merge conflict in nixos/doc/manual/release-notes/rl-2111.section.md
> Auto-merging nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> CONFLICT (content): Merge conflict in nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> ```

Should be fixed now :)
