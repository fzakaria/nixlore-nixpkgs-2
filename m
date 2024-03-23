From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imaginer: 0.1.3 -> 0.1.5
Date: Sat, 23 Mar 2024 18:05:09 +0000
Message-ID: <231479.rc1536670935@nixpkgs.nixlore.dev>
In-Reply-To: <231479.patch.c2f4bc9bb6ea@nixpkgs.nixlore.dev>
References: <231479@nixpkgs.nixlore.dev> <231479.patch.c2f4bc9bb6ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231479#discussion_r1536670935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/imaginer/default.nix b/pkgs/applications/misc/imaginer/default.nix
> @@ -18,13 +18,13 @@
> [...]
> +  version = "0.2.1";
>  
>    src = fetchFromGitHub {
>      owner = "ImaginerApp";
>      repo = "Imaginer";
>      rev = "v${version}";
> -    hash = "sha256-x1ZnmfaMfxnITiuFDlMPfTU8KZbd1ME9jDevnlsrbJs=";
> +    hash = "sha256-041liw80q824mgfgh4zsz41kssz13apxkxyhipdg89hyx6k8gl5p=";

```suggestion
    hash = "sha256-t9CHpukeJvTajdD32a8a4Ws9A/n6E/jcq0QgDBCPNBA=";
```
