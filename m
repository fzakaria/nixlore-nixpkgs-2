From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimiv-qt: init at 0.8.0
Date: Sat, 27 Feb 2021 09:04:30 +0000
Message-ID: <114507.rc584093468@nixpkgs.nixlore.dev>
In-Reply-To: <114507.patch.e9b96bfaca29@nixpkgs.nixlore.dev>
References: <114507@nixpkgs.nixlore.dev> <114507.patch.e9b96bfaca29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114507#discussion_r584093468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10774,4 +10774,14 @@
>      github = "benneti";
>      githubId = 11725645;
>    };
> +  dschrempf= {

Please put this into a separate commit with the message ``maintainers: add dschrempf``.

```suggestion
  dschrempf = {
```
