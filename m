From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add KiKit and dependencies
Date: Sat, 11 Mar 2023 03:37:59 +0000
Message-ID: <211829.rc1133023934@nixpkgs.nixlore.dev>
In-Reply-To: <211829.patch.18bc6c1176d3@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev> <211829.patch.18bc6c1176d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829#discussion_r1133023934
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybars3/default.nix b/pkgs/development/python-modules/pybars3/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  meta = with lib; {
> +    description = "Handlebars.js for Python 3 and 2";
> +    homepage = "https://github.com/wbond/pybars3";
> +    license = licenses.lgpl3Only;
> +    maintainers = with maintainers; [ tmarkus ];
> +  };
> +}
> +

```suggestion
```
