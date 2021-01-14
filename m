From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beefi: Init at 0.1.1
Date: Thu, 14 Jan 2021 07:09:06 +0000
Message-ID: <109329.rc557085483@nixpkgs.nixlore.dev>
In-Reply-To: <109329.patch.85ec1ece131f@nixpkgs.nixlore.dev>
References: <109329@nixpkgs.nixlore.dev> <109329.patch.85ec1ece131f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109329#discussion_r557085483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/beefi/default.nix b/pkgs/os-specific/linux/beefi/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "jfeick";
> +    repo = "beefi";
> +    rev = version;
> +    sha256 = "1180avalbw414q1gnfqdgc9zg3k9y0401kw9qvcn51qph81d04v5";
> +  };
> +
> +  outputs = [ "out" "man" ];
> +

```suggestion
```
