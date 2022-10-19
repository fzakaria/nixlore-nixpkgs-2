From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvitop: init at 0.10.0
Date: Wed, 19 Oct 2022 14:13:15 +0000
Message-ID: <196733.rc999517457@nixpkgs.nixlore.dev>
In-Reply-To: <196733.patch.687253e0b06b@nixpkgs.nixlore.dev>
References: <196733@nixpkgs.nixlore.dev> <196733.patch.687253e0b06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196733#discussion_r999517457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvitop/default.nix b/pkgs/tools/system/nvitop/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "XuehaiPan";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-nGdEMLxpw2Ts0dypkoZg3r2NF4IeT1ykbRmrmf9qxrA=";
> +  };
> +
> +  nativeBuildInputs = [ ];
> +

```suggestion
```
