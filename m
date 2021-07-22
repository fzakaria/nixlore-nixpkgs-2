From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Avogadro2: init at 1.94.0
Date: Thu, 22 Jul 2021 13:21:45 +0000
Message-ID: <130359.rc674789742@nixpkgs.nixlore.dev>
In-Reply-To: <130359.patch.a54c0b9503e3@nixpkgs.nixlore.dev>
References: <130359@nixpkgs.nixlore.dev> <130359.patch.a54c0b9503e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130359#discussion_r674789742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/libmsym/default.nix b/pkgs/development/libraries/science/chemistry/libmsym/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256= "k+OEwrA/saupP/wX6Ii5My0vffiJ0X9xMCTrliMSMik=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ ];
> +

```suggestion
```
