From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Sat, 22 May 2021 18:25:14 +0000
Message-ID: <118921.rc637435736@nixpkgs.nixlore.dev>
In-Reply-To: <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r637435736
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -290,6 +290,12 @@
>      githubId = 335271;
>      name = "James Alexander Feldman-Crough";
>    };
> +  afontain = {

```suggestion
  necessarily-equal = {
```
could you use your github name there, so others can just use it to mention you here? it's always an issue when it's not identical
