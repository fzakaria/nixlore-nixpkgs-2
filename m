From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblinphone: add back QR support
Date: Sun, 08 Oct 2023 15:38:57 +0000
Message-ID: <259771.rc1349736478@nixpkgs.nixlore.dev>
In-Reply-To: <259771.patch.ae8f0d7b1e6e@nixpkgs.nixlore.dev>
References: <259771@nixpkgs.nixlore.dev> <259771.patch.ae8f0d7b1e6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259771#discussion_r1349736478
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblinphone/default.nix b/pkgs/development/libraries/liblinphone/default.nix
> @@ -5,6 +5,7 @@
>  , cmake
>  , doxygen
>  , fetchFromGitLab
> +, fetchpatch

```suggestion
```
