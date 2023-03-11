From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add KiKit and dependencies
Date: Sat, 11 Mar 2023 03:38:44 +0000
Message-ID: <211829.rc1133024039@nixpkgs.nixlore.dev>
In-Reply-To: <211829.patch.37ca6fa26517@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev> <211829.patch.37ca6fa26517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829#discussion_r1133024039
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solidpython/default.nix b/pkgs/development/python-modules/solidpython/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    description = "Python interface to the OpenSCAD declarative geometry language";
> +    homepage = "https://github.com/SolidCode/SolidPython";
> +    license = licenses.lgpl21Only;
> +    maintainers = with maintainers; [ tmarkus ];
> +  };
> +}
> +

```suggestion
```
