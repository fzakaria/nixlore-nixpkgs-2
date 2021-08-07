From: "nwg" <nwg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinyin-tool: init at 0.1.3
Date: Sat, 07 Aug 2021 16:20:20 +0000
Message-ID: <132951.c894674877@nixpkgs.nixlore.dev>
In-Reply-To: <132951@nixpkgs.nixlore.dev>
References: <132951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132951#issuecomment-894674877
X-GitHub-Login: nwg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built successfully on Mac OS X Big Sur 11.5

```
# nix-build --version
nix-build (Nix) 2.4pre20210601_5985b8b
# nix-build 'https://github.com/neonfuz/nixpkgs/archive/pinyin-tool.tar.gz' -A pinyin-tool
```
