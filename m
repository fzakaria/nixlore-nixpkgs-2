From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kops: 1.21.0 -> 1.21.1
Date: Sun, 29 Aug 2021 02:27:23 +0000
Message-ID: <136057.rc697944320@nixpkgs.nixlore.dev>
In-Reply-To: <136057.patch.4d0f522e5c72@nixpkgs.nixlore.dev>
References: <136057@nixpkgs.nixlore.dev> <136057.patch.4d0f522e5c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136057#discussion_r697944320
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -7,7 +7,7 @@ In addition to numerous new and upgraded packages, this release has the followin
>  ## Highlights {#sec-release-21.11-highlights}
>  
>  - PHP now defaults to PHP 8.0, updated from 7.4.
> -- kOps now defaults to 1.21.0, which uses containerd as the default runtime.
> +- kOps now defaults to 1.21.1, which uses containerd as the default runtime.

Nit: Would be nice to add an empty line like other items.

```suggestion

- kOps now defaults to 1.21.1, which uses containerd as the default runtime.
```
