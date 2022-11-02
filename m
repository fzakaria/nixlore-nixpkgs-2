From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE won't build on i686
Date: Wed, 02 Nov 2022 22:09:15 +0000
Message-ID: <195710.c1301384029@nixpkgs.nixlore.dev>
In-Reply-To: <195710@nixpkgs.nixlore.dev>
References: <195710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195710#issuecomment-1301384029
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got i686-linux version of the `nix` attribute on the latest `nixos-22.05` channel.  You can download e.g. by
```
nix-store --realize -Q /nix/store/wxrffrz1kaqjrfm3fa16j2m30ddfvc7i-nix-2.8.1
```
