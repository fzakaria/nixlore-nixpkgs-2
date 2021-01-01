From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldeep: init at 1.0.9
Date: Fri, 01 Jan 2021 19:50:35 +0000
Message-ID: <108120.rc550800526@nixpkgs.nixlore.dev>
In-Reply-To: <108120.patch.154bd250674e@nixpkgs.nixlore.dev>
References: <108120@nixpkgs.nixlore.dev> <108120.patch.154bd250674e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108120#discussion_r550800526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ldeep/default.nix b/pkgs/tools/security/ldeep/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    ldap3
> +    termcolor
> +    tqdm
> +  ];
> +
> +  # no tests are present
> +  doCheck = false;
> +

```suggestion
```
