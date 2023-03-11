From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add KiKit and dependencies
Date: Sat, 11 Mar 2023 03:37:09 +0000
Message-ID: <211829.rc1133023848@nixpkgs.nixlore.dev>
In-Reply-To: <211829.patch.b698139bfff4@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev> <211829.patch.b698139bfff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829#discussion_r1133023848
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/euclid3/default.nix b/pkgs/development/python-modules/euclid3/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  meta = with lib; {
> +    description = "2D and 3D vector, matrix, quaternion and geometry module";
> +    homepage = "https://pypi.org/project/euclid3/";
> +    license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ tmarkus ];
> +  };
> +}
> +

```suggestion
```
