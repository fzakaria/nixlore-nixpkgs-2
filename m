From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuspell: 4.0.1 -> 4.2.0
Date: Fri, 20 Nov 2020 00:37:20 +0000
Message-ID: <104291.r534990369@nixpkgs.nixlore.dev>
In-Reply-To: <104291@nixpkgs.nixlore.dev>
References: <104291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104291#pullrequestreview-534990369
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix path-info -S`
```
/nix/store/kp07g7dikb9my3x67l43zqpp1z4w2jp6-nuspell-4.0.1	   92477088
/nix/store/6sq7cx9vzdxzjppsnpkl4w7c9w32irhc-nuspell-4.1.0	   92504448
```
Result of `nixpkgs-review pr 104291` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- nuspell

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.155-1.pvops.qubes.x86_64, Fedora, 32 (Thirty Two)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201118_79aa7d9`
 - channels(user): `"nixpkgs-21.03pre252431.4f3475b113c"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`

Reviewed-by: omasanori <omasanori@users.noreply.github.com>
