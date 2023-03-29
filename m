From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Oni2: Update Python and Update License
Date: Wed, 29 Mar 2023 06:30:36 +0000
Message-ID: <223107.rc1151450584@nixpkgs.nixlore.dev>
In-Reply-To: <223107.patch.6e413c39ede6@nixpkgs.nixlore.dev>
References: <223107@nixpkgs.nixlore.dev> <223107.patch.6e413c39ede6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223107#discussion_r1151450584
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/oni2/default.nix b/pkgs/applications/editors/oni2/default.nix
> @@ -4,9 +4,9 @@ let mkOni2 = callPackage ./common.nix { };
> [...]
>    license = {
> -    fullName = "Outrun Labs End User License Agreement";
> -    url = "https://github.com/onivim/oni2/blob/master/Outrun-Labs-EULA-v1.1.md";
> -    free = false;
> +    fullName = "MIT";
> +    url = "https://github.com/onivim/oni2/blob/master/LICENSE.md";
> +    free = true;
>    };

```suggestion
```
