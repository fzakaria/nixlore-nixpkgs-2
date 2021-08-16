From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.05] (KDE Plasma) Network connections page just doesn't open
Date: Mon, 16 Aug 2021 16:51:25 +0000
Message-ID: <125545.c899661583@nixpkgs.nixlore.dev>
In-Reply-To: <125545@nixpkgs.nixlore.dev>
References: <125545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125545#issuecomment-899661583
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm glad I'm not the only one. I have this issue with network connections KCM as well. And just like @autrimpo, `neochat` segfaults for me as well.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.11pre309388.2435ea48c3b"`
 - channels(bill): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
