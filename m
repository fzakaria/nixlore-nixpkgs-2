From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd: binary not present
Date: Wed, 17 Nov 2021 12:54:24 +0000
Message-ID: <128909.c971551885@nixpkgs.nixlore.dev>
In-Reply-To: <128909@nixpkgs.nixlore.dev>
References: <128909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128909#issuecomment-971551885
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this again with `nixos-unstable` and version 13.0.0 of clang-tools:

```
/nix/store/pkc8gzxdxp71b0x8940kgjc1h2m4qzd0-clang-tools-13.0.0/bin/clangd: line 27: /nix/store/1f8vwdir1p2z48ppqm6zcm29y73r2q1x-clang-13.0.0/bin/clangd: No such file or directory
```
