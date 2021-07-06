From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kops: 1.20.1 -> 1.20.2
Date: Tue, 06 Jul 2021 00:06:40 +0000
Message-ID: <128801.rc664161145@nixpkgs.nixlore.dev>
In-Reply-To: <128801.patch.55bb768dc13f@nixpkgs.nixlore.dev>
References: <128801@nixpkgs.nixlore.dev> <128801.patch.55bb768dc13f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128801#discussion_r664161145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
> @@ -65,8 +65,8 @@ rec {
>    };
>  
>    kops_1_20 = mkKops rec {
> -    version = "1.20.1";
> -    sha256 = "sha256-k6ODXbh7Bh+rBw6bjSNLxLY0fz7JLnrmJibnXz5qnSc=";
> +    version = "1.20.2";
> +    sha256 = "1yafvimyl8xmzanmfl34ankkp0arggxiz49hsf8ds4hj3d68mn1f";

```suggestion
    sha256 = "011ib3xkj6nn7qax8d0ns8y4jhkwwmry1qnzxklvzssaxhmzs557";
```
