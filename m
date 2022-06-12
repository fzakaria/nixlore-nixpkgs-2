From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sil-q: init at 1.5.0
Date: Sun, 12 Jun 2022 21:22:51 +0000
Message-ID: <177331.rc895234930@nixpkgs.nixlore.dev>
In-Reply-To: <177331.patch.b5b5ae6e0356@nixpkgs.nixlore.dev>
References: <177331@nixpkgs.nixlore.dev> <177331.patch.b5b5ae6e0356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177331#discussion_r895234930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6684,6 +6684,13 @@
>        fingerprint = "932F 3E8E 1C0F 4A98 95D7  B8B8 B0CA A28A 0295 8308";
>      }];
>    };
> +  kenran_ = {

```suggestion
  kenran = {
```
I don't think we need the extra underline.
