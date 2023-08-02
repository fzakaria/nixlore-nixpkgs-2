From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongocxx: init at 3.8.0
Date: Wed, 02 Aug 2023 16:42:23 +0000
Message-ID: <246425.rc1282173683@nixpkgs.nixlore.dev>
In-Reply-To: <246425.patch.abcc2729c966@nixpkgs.nixlore.dev>
References: <246425@nixpkgs.nixlore.dev> <246425.patch.abcc2729c966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246425#discussion_r1282173683
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mongocxx/default.nix b/pkgs/development/libraries/mongocxx/default.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib

```suggestion
{ lib
```
