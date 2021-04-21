From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorex: init at 0.3.0
Date: Wed, 21 Apr 2021 00:37:00 +0000
Message-ID: <120000.rc617123741@nixpkgs.nixlore.dev>
In-Reply-To: <120000.patch.18805bd553a4@nixpkgs.nixlore.dev>
References: <120000@nixpkgs.nixlore.dev> <120000.patch.18805bd553a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120000#discussion_r617123741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/xorex/default.nix b/pkgs/tools/security/xorex/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Neo23x0";
> +    repo = "xorex";
> +    rev = version;
> +    sha256 = "rBsOSXWnHRhpLmq20XBuGx8gGBM8ouMyOISkbzUcvE4=";
> +  };
> +
> +  format = "other";

```suggestion
```
