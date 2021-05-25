From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Tue, 25 May 2021 14:34:21 +0000
Message-ID: <123298.c847922635@nixpkgs.nixlore.dev>
In-Reply-To: <123298@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#issuecomment-847922635
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, it works with the latest nix version (master) even if sandbox is disabled, so I guess it's a nix issue?

Current version for master:

```
$ nix --version
nix (Nix) 2.4pre20210525_19396f2
```
