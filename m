From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-ndn: 0.3-3 -> 0.4.1
Date: Mon, 28 Aug 2023 21:07:19 +0000
Message-ID: <251985.rc1307951848@nixpkgs.nixlore.dev>
In-Reply-To: <251985.rc1307891406@nixpkgs.nixlore.dev>
References: <251985@nixpkgs.nixlore.dev> <251985.rc1307891406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251985#discussion_r1307951848
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ndn/default.nix b/pkgs/development/python-modules/python-ndn/default.nix
> @@ -4,33 +4,39 @@
> [...]
>      owner = "named-data";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-XS71oIydyLYtx6OQGO5NrhjVSyZxnhufrZ1y/6TffPo=";
> +    hash = "sha256-ArTP4LQu7VNjI/N13gMTc1SDiNmW5l4GdLYOk8JEfKg=";
>    };
>  
>    disabled = pythonOlder "3.9";

Good catch
