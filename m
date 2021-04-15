From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: 0.10.1 -> 0.11.0
Date: Thu, 15 Apr 2021 16:22:05 +0000
Message-ID: <118819.rc614213766@nixpkgs.nixlore.dev>
In-Reply-To: <118819.patch.a5aa71ee4734@nixpkgs.nixlore.dev>
References: <118819@nixpkgs.nixlore.dev> <118819.patch.a5aa71ee4734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118819#discussion_r614213766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tremor-rs/default.nix b/pkgs/tools/misc/tremor-rs/default.nix
> @@ -3,22 +3,26 @@
> [...]
>      repo = "tremor-runtime";
>      rev = "v${version}";
> -    sha256 = "1z1khxfdj2j0xf7dp0x2cd9kl6r4qicp7kc4p4sdky2yib66512y";
> +    sha256 = "19g0ijkclrza6s0qcbwwh3lhlkisy00ffcl0c0d7dfqwrcisgz57";
>    };
>  
> -  cargoSha256 = "sha256-rN/d6BL2d0D0ichQR6v0543Bh/Y2ktz8ExMH50M8B8c=";
> +  cargoSha256 = "0siv0m5zyc0vww5w5bpjxwr65sqnnnl4wq1w9ck196w7y3bwhqzs";

```suggestion
  cargoSha256 = "1xv205czb2z6qpqi6vslyrx2n21510qqa11i2hwya3jdcc9lkrsd";
```
