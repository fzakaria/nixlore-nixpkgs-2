From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nhost: init at 1.5.2
Date: Wed, 02 Aug 2023 18:29:52 +0000
Message-ID: <246506.rc1282279669@nixpkgs.nixlore.dev>
In-Reply-To: <246506.rc1280501423@nixpkgs.nixlore.dev>
References: <246506@nixpkgs.nixlore.dev> <246506.rc1280501423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246506#discussion_r1282279669
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nhost/default.nix b/pkgs/development/web/nhost/default.nix
> @@ -0,0 +1,29 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, lib
> +}:

Of course either way isn't blocking to me, it's more an improvement suggestion, whatever way @andr-ec goes with that pleases you is fine with me!
