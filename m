From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airgeddon: init at 11.01
Date: Sat, 21 May 2022 23:15:40 +0000
Message-ID: <173885.rc878770616@nixpkgs.nixlore.dev>
In-Reply-To: <173885.patch.1e5b8da09de9@nixpkgs.nixlore.dev>
References: <173885@nixpkgs.nixlore.dev> <173885.patch.1e5b8da09de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173885#discussion_r878770616
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/airgeddon/default.nix b/pkgs/tools/networking/airgeddon/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +, hcxtools
> +, hostapd
> +, lighttpd
> +, mdk4
> +, nftables
> +, openssl
> +, pixiewps
> +, reaverwps-t6x # Could be the upstream versin too

```suggestion
, reaverwps-t6x # Could be the upstream version too
```
