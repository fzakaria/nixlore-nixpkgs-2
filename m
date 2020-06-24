From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspy: init at 7.0-rc2
Date: Wed, 24 Jun 2020 21:51:04 +0000
Message-ID: <91255.rc445192190@nixpkgs.nixlore.dev>
In-Reply-To: <91255.rc444838106@nixpkgs.nixlore.dev>
References: <91255@nixpkgs.nixlore.dev> <91255.rc444838106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91255#discussion_r445192190
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspy/default.nix b/pkgs/development/tools/ilspy/default.nix
> @@ -0,0 +1,56 @@
> +{ pkgs ? (import <nixpkgs> {})}:

done in 2d064c120915267b65d41a1d9f3ddd51021db4da
