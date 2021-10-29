From: "flexagoon" <flexagoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] synergy: 1.13.1.41 -> 1.14.1.32
Date: Fri, 29 Oct 2021 18:59:25 +0000
Message-ID: <143683.rc739469025@nixpkgs.nixlore.dev>
In-Reply-To: <143683.patch.01dfe5f35312@nixpkgs.nixlore.dev>
References: <143683@nixpkgs.nixlore.dev> <143683.patch.01dfe5f35312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143683#discussion_r739469025
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -5,14 +5,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "symless";
>      repo = "synergy-core";
>      rev = "${version}-stable";
>      fetchSubmodules = true;
> -    sha256 = "1phg0szc9g018zxs5wbys4drzq1cdhyzajfg45l6a3fmi6qdi1kw";
> +    sha256 = "1hb62znagdbgs2yf9fp6mb7ixqya6lc4hjk2fhrfi07qy18dh537";

```suggestion
    sha256 = "123p75rm22vb3prw1igh0yii2y4bvv7r18iykfvmnr41hh4w7z2p";
```
