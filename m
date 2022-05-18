From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 18 May 2022 14:16:38 +0000
Message-ID: <162484.rc875955844@nixpkgs.nixlore.dev>
In-Reply-To: <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r875955844
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -714,6 +714,7 @@ In addition to numerous new and upgraded packages, this release has the followin
>    redis-cli save
>    cp /var/lib/redis/dump.rdb "/var/lib/redis-mastodon/dump.rdb"
>    ```
> +- Added the `keter` module. This makes working with keter a lot easier for nixos and nix applications deployments.

```suggestion
- Added the `keter` NixOS module. This makes working with keter a lot easier for NixOS and Nix deployments.
```
