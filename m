From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chamber: init at 2.8.2
Date: Tue, 18 Aug 2020 23:28:42 +0000
Message-ID: <95745.rc472548649@nixpkgs.nixlore.dev>
In-Reply-To: <95745.patch.ff0130352748@nixpkgs.nixlore.dev>
References: <95745@nixpkgs.nixlore.dev> <95745.patch.ff0130352748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95745#discussion_r472548649
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4177,6 +4177,12 @@
>      githubId = 87115;
>      name = "Wael Nasreddine";
>    };
> +  kalekseev = {

Please move this to a separate commit:
```
maintainers: add kalekseev
chamber: init at 2.8.2
```
