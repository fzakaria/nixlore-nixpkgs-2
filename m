From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.unite-shell: init at 44
Date: Fri, 08 Jan 2021 08:22:38 +0000
Message-ID: <108714.rc553802364@nixpkgs.nixlore.dev>
In-Reply-To: <108714.patch.a31ffc89e83b@nixpkgs.nixlore.dev>
References: <108714@nixpkgs.nixlore.dev> <108714.patch.a31ffc89e83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108714#discussion_r553802364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7551,6 +7551,12 @@
>      githubId = 395821;
>      name = "rht";
>    };
> +  rhoriguchi  = {

Please put this into a separate commit with the message ``maintainers: add rhoriguchi``.

```suggestion
  rhoriguchi = {
```
