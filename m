From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yubioath-flutter
Date: Wed, 24 May 2023 20:26:28 +0000
Message-ID: <232092.c1561882763@nixpkgs.nixlore.dev>
In-Reply-To: <232092@nixpkgs.nixlore.dev>
References: <232092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232092#issuecomment-1561882763
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.1-zen1, NixOS, 23.05 (Stoat), 23.05.20230522.7084250`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/hc2y6044ksiz4vs1cyhy6qzd6szxvm4c-source`
```
Builds and runs correctly for me.
