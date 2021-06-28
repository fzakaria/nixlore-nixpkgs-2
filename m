From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Kernels 2021-06-28
Date: Mon, 28 Jun 2021 19:14:13 +0000
Message-ID: <128538.c869952075@nixpkgs.nixlore.dev>
In-Reply-To: <128538@nixpkgs.nixlore.dev>
References: <128538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128538#issuecomment-869952075
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a patch became redundant:

```
applying patch /nix/store/p3pvbsyh6bh318jynsaxk95d3bas7af3-rtnetlink_fix_regression_in_bridge_vlan_configuration.patch
patching file net/core/rtnetlink.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file net/core/rtnetlink.c.rej
```
