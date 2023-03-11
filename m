From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add KiKit and dependencies
Date: Sat, 11 Mar 2023 03:38:31 +0000
Message-ID: <211829.rc1133024010@nixpkgs.nixlore.dev>
In-Reply-To: <211829.patch.3f60b063420b@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev> <211829.patch.3f60b063420b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829#discussion_r1133024010
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymeta3/default.nix b/pkgs/development/python-modules/pymeta3/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = with lib; {
> +    description = "A Pattern-Matching Language Based on Python";
> +    homepage = "https://github.com/wbond/pymeta3";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ tmarkus ];
> +  };
> +}
> +

```suggestion
```
