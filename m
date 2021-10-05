From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole: init at 2.0.0
Date: Tue, 05 Oct 2021 09:11:08 +0000
Message-ID: <140581.rc722043877@nixpkgs.nixlore.dev>
In-Reply-To: <140581.patch.a13747dcac8c@nixpkgs.nixlore.dev>
References: <140581@nixpkgs.nixlore.dev> <140581.patch.a13747dcac8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140581#discussion_r722043877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mole/default.nix b/pkgs/tools/networking/mole/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "11q48wfsr35xf2gmvh4biq4hlpba3fh6lrm3p9wni0rl1nxy40i7";
> +  };
> +
> +  vendorSha256 = "1qm328ldkaifj1vsrz025vsa2wqzii9rky00b6wh8jf31f4ljbzv";
> +
> +  #doCheck = false;
> +

```suggestion
```
