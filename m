From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jq: 1.6 -> 1.7
Date: Tue, 12 Sep 2023 12:57:12 +0000
Message-ID: <246515.rc1323000809@nixpkgs.nixlore.dev>
In-Reply-To: <246515.patch.09e3d7d7e417@nixpkgs.nixlore.dev>
References: <246515@nixpkgs.nixlore.dev> <246515.patch.09e3d7d7e417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246515#discussion_r1323000809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -187,6 +187,8 @@
>  
>  - New options were added to `services.searx` for better SearXNG support, including options for the built-in rate limiter and bot protection and automatically configuring a local redis server.
>  
> +- `jq` has had its [first release in 5 years](https://github.com/jqlang/jq/releases/tag/jq-1.7).

```suggestion
- `jq` was updated to 1.7, its [first release in 5 years](https://github.com/jqlang/jq/releases/tag/jq-1.7).
```
