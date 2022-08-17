From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotags: reinit at 1.4.1
Date: Wed, 17 Aug 2022 11:31:33 +0000
Message-ID: <184562.rc947816013@nixpkgs.nixlore.dev>
In-Reply-To: <184562.patch.52edc85c1f45@nixpkgs.nixlore.dev>
References: <184562@nixpkgs.nixlore.dev> <184562.patch.52edc85c1f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184562#discussion_r947816013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13498,6 +13498,15 @@
>      githubId = 619015;
>      name = "Svintsov Dmitry";
>    };
> +  urandom = {

```suggestion
  arnottcr = {
```
Can you please use a name that is somehow related to your existing profile to make it easier to request review from or ping you?
