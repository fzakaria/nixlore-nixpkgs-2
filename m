From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-cli: 0.0.9 -> 0.1.0
Date: Sun, 30 Jan 2022 04:38:29 +0000
Message-ID: <157217.rc795124864@nixpkgs.nixlore.dev>
In-Reply-To: <157217.patch.e023c8d6d9b8@nixpkgs.nixlore.dev>
References: <157217@nixpkgs.nixlore.dev> <157217.patch.e023c8d6d9b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157217#discussion_r795124864
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -1,15 +1,15 @@
> [...]
>        asset = "scala-cli-x86_64-apple-darwin.gz";
> -      sha256 = "sha256-1KwJuapqGhMEIMwrJp2LKlpYFtl+OP9DyaMtge9ZedI=";
> +      sha256 = "sha256-YoMwtaif7q7Ht8fWRQRGeP0.3Pl5KTIUk8fGGKhelc68";
>      };
>      x86_64-linux = {
>        asset = "scala-cli-x86_64-pc-linux.gz";
> -      sha256 = "sha256-IDXO+MgFlnT7VPugcQr/IGLZeD/vWFqJ0D0zVIbTtk4=";
> +      sha256 = "sha256-YjMdhuo9hQCGtq1qYFKUY8S6nz8dpZt+PsngbF6r/C8";

```suggestion
      sha256 = "sha256-YjMdhuo9hQCGtq1qYFKUY8S6nz8dpZt+PsngbF6r/C8=";
```
