From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] haskellPackages: update stackage and hackage
Date: Mon, 26 Jul 2021 13:06:01 +0000
Message-ID: <130424.rc676585166@nixpkgs.nixlore.dev>
In-Reply-To: <130424.patch.19a763458d70@nixpkgs.nixlore.dev>
References: <130424@nixpkgs.nixlore.dev> <130424.patch.19a763458d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130424#discussion_r676585166
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
> @@ -241,6 +241,14 @@ When you've double-checked these points, go ahead and merge the `haskell-updates
>  After merging, **make sure not to delete the `haskell-updates` branch**, since it
>  causes all currently open Haskell-related pull-requests to be automatically closed on GitHub.
>  
> +## Update Hackage Version Information
> +
> +After merging into master you can update what hackage displays as the current

```suggestion
After merging into `master` you can update what hackage displays as the current
```
