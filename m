From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cakelisp: init at 0.1.0
Date: Fri, 25 Dec 2020 12:22:31 +0000
Message-ID: <107439.rc548865607@nixpkgs.nixlore.dev>
In-Reply-To: <107439.patch.805788f40a63@nixpkgs.nixlore.dev>
References: <107439@nixpkgs.nixlore.dev> <107439.patch.805788f40a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107439#discussion_r548865607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cakelisp/default.nix b/pkgs/development/compilers/cakelisp/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "1754288817ea325b466a6b80d2c29beff6f5580a";
> +    sha256 = "1l7vg4y3ysxdjk3hn8mbhcnw3k3lnpa268j39k8m0m7b45p6lgwa";
> +  };
> +
> +  buildInputs = [ gcc ];
> +
> +  postPatch = ''
> +

```suggestion
```
