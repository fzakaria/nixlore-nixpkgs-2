From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 11:09:54 +0000
Message-ID: <175919.rc888847756@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.76706f677617@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.76706f677617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888847756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9982,6 +9982,19 @@
> [...]
> +    githubId = 101753;
> +    keys = [{
> +      longkeyid = "rsa4096/0x00BCF29B32080700";
> +      fingerprint = "5D69 CF04 B7BC 2BC1 A567  9267 00BC F29B 3208 0700";
> +    }];
> +  };
> +
>    philandstuff = {

```suggestion
  };
  philandstuff = {
```
