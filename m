From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add new Google Cloud image for the current release
Date: Sat, 20 Mar 2021 14:43:25 +0000
Message-ID: <117021.rc598119730@nixpkgs.nixlore.dev>
In-Reply-To: <117021.patch.606b49721f3b@nixpkgs.nixlore.dev>
References: <117021@nixpkgs.nixlore.dev> <117021.patch.606b49721f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117021#discussion_r598119730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/gce/create-gce.sh b/nixos/maintainers/scripts/gce/create-gce.sh
> @@ -2,6 +2,7 @@
>  #! nix-shell -i bash -p google-cloud-sdk
>  
>  set -euo pipefail
> +#set -x

```suggestion
```
