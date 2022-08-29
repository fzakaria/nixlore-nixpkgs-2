From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.inotify: init at 3.0.0
Date: Mon, 29 Aug 2022 18:41:29 +0000
Message-ID: <188630.rc957681242@nixpkgs.nixlore.dev>
In-Reply-To: <188630.rc956757738@nixpkgs.nixlore.dev>
References: <188630@nixpkgs.nixlore.dev> <188630.rc956757738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188630#discussion_r957681242
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/inotify/default.nix b/pkgs/development/php-packages/inotify/default.nix
> @@ -0,0 +1,19 @@
> +{ buildPecl
> +, lib

nixpkgs is a big mess due to no strict enforcing of styles. So if it's not unreadable or a horrible mess. Then meh :shrug:
