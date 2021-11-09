From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate-libcds: init at 1.0.0
Date: Tue, 09 Nov 2021 04:14:12 +0000
Message-ID: <145157.rc745275749@nixpkgs.nixlore.dev>
In-Reply-To: <145157@nixpkgs.nixlore.dev>
References: <145157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145157#discussion_r745275749
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcds/default.nix b/pkgs/development/libraries/libcds/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-THThEzS8gGdwn3h0EBttaX5ljZH9Ma2Rcg143+GIdU8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    gcc
> +  ];

```suggestion
```
