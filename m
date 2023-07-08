From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lune: init at version 0.7.4
Date: Sat, 08 Jul 2023 22:53:54 +0000
Message-ID: <242286.rc1257383246@nixpkgs.nixlore.dev>
In-Reply-To: <242286.patch.7327ac238b5c@nixpkgs.nixlore.dev>
References: <242286@nixpkgs.nixlore.dev> <242286.patch.7327ac238b5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242286#discussion_r1257383246
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lune/default.nix b/pkgs/development/interpreters/lune/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, pkg-config
> +, stdenv

```suggestion
```
