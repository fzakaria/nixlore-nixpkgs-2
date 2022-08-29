From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.inotify: init at 3.0.0
Date: Mon, 29 Aug 2022 17:35:00 +0000
Message-ID: <188630.rc957624794@nixpkgs.nixlore.dev>
In-Reply-To: <188630.rc956757738@nixpkgs.nixlore.dev>
References: <188630@nixpkgs.nixlore.dev> <188630.rc956757738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188630#discussion_r957624794
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/inotify/default.nix b/pkgs/development/php-packages/inotify/default.nix
> @@ -0,0 +1,19 @@
> +{ buildPecl
> +, lib

I don't see how different styles of defining input args is a mess :shrug:  
Let's not discuss these things on a case-by-case basis, as soon as there's agreement on a formatter & code-style it'll be consistent anyways.
