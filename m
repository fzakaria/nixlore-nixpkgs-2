From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: support SSE-C for S3 primary storage
Date: Fri, 24 Feb 2023 11:38:34 +0000
Message-ID: <217515.rc1116870233@nixpkgs.nixlore.dev>
In-Reply-To: <217515.rc1116833292@nixpkgs.nixlore.dev>
References: <217515@nixpkgs.nixlore.dev> <217515.rc1116833292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217515#discussion_r1116870233
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -266,3 +266,5 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - The option `services.nomad.extraSettingsPlugins` has been fixed to allow more than one plugin in the path.
>  
>  - The option `services.prometheus.exporters.pihole.interval` does not exist anymore and has been removed.
> +
> +- `nextcloud` has an option to enable SSE-C in S3.

Done
