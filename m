From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-musicfox: add nix-update-script to passthru
Date: Thu, 04 May 2023 09:51:29 +0000
Message-ID: <229853.rc1184798614@nixpkgs.nixlore.dev>
In-Reply-To: <229853.patch.02adfa101af4@nixpkgs.nixlore.dev>
References: <229853@nixpkgs.nixlore.dev> <229853.patch.02adfa101af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229853#discussion_r1184798614
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/go-musicfox/default.nix b/pkgs/applications/audio/go-musicfox/default.nix
> @@ -4,6 +4,8 @@
>  , pkg-config
>  , alsa-lib
>  , flac
> +, nix-update-script
> +,

```suggestion
```
