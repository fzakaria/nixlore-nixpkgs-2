From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 0.32.1 -> 0.33.1
Date: Fri, 08 Oct 2021 11:59:31 +0000
Message-ID: <140769.rc724948647@nixpkgs.nixlore.dev>
In-Reply-To: <140769.patch.cd8b4d3ba988@nixpkgs.nixlore.dev>
References: <140769@nixpkgs.nixlore.dev> <140769.patch.cd8b4d3ba988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140769#discussion_r724948647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/open-policy-agent/default.nix b/pkgs/development/tools/open-policy-agent/default.nix
> @@ -1,26 +1,69 @@
> [...]
>      repo = "opa";
>      rev = "v${version}";
> -    sha256 = "sha256-pd0bOE0cSi+93B0U46KpeC7AHgsV3oBJcT/wg8XED5Y=";
> +    sha256 = "sha256-n0VuzYlgn9IGiaxzDeuVjMqFbDwTe3UjExk7BT2DNZc=";
>    };
>    vendorSha256 = null;
>  
> +  # Install completions post-install

```suggestion
```
