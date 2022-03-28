From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] nixos/default.nix: Use extendModules
Date: Mon, 28 Mar 2022 22:40:57 +0000
Message-ID: <166148.r923832961@nixpkgs.nixlore.dev>
In-Reply-To: <166148@nixpkgs.nixlore.dev>
References: <166148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166148#pullrequestreview-923832961
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[nix-shell:~/.cache/nixpkgs-review/pr-166148]$ nix-build ./nixpkgs/nixos/release.nix -A iso_minimal.x86_64-linux
/nix/store/xqxpngj33zaxd6vcqz8v8pdanx64sz2k-nixos-minimal-21.11beta333507.8bcc413-x86_64-linux.iso
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
