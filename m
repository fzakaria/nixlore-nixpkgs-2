From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.2.14 -> 2.2.15
Date: Wed, 31 Mar 2021 14:44:07 +0000
Message-ID: <118138.rc604962173@nixpkgs.nixlore.dev>
In-Reply-To: <118138.patch.d465cf9cf935@nixpkgs.nixlore.dev>
References: <118138@nixpkgs.nixlore.dev> <118138.patch.d465cf9cf935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118138#discussion_r604962173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/gemset_libvirt.nix b/pkgs/development/tools/vagrant/gemset_libvirt.nix
> @@ -151,9 +161,9 @@
> [...]
> +      sha256 = "07j30w23syvzrhznad9dkh1ks4lzxzi7ak2966b7i7wr4kz8x1hp";
>        type = "gem";
>      };
> -    version = "0.2.1";
> +    version = "0.4.0";
>    };
> -}
> +}

Missing final new line.
