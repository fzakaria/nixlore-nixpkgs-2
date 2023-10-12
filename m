From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttags: init at 0.3.0
Date: Thu, 12 Oct 2023 17:37:57 +0000
Message-ID: <260722.rc1357172024@nixpkgs.nixlore.dev>
In-Reply-To: <260722.patch.372b3c4d8be2@nixpkgs.nixlore.dev>
References: <260722@nixpkgs.nixlore.dev> <260722.patch.372b3c4d8be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260722#discussion_r1357172024
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ttags/default.nix b/pkgs/development/tools/misc/ttags/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +      Supported languages:
> +      - JavaScript
> +      - Ruby
> +      - Rust
> +      - Haskell
> +    '';
> +    homepage = "https://github.com/npezze03/ttags";

```suggestion
    homepage = "https://github.com/npezza93/ttags";
```
there is a minor typo in this link
