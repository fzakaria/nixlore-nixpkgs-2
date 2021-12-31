From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Fri, 31 Dec 2021 18:29:07 +0000
Message-ID: <152724.rc777042837@nixpkgs.nixlore.dev>
In-Reply-To: <152724.rc776786303@nixpkgs.nixlore.dev>
References: <152724@nixpkgs.nixlore.dev> <152724.rc776786303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152724#discussion_r777042837
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
> @@ -101,6 +101,10 @@
>        "workspace-indicator@gnome-shell-extensions.gcampax.github.com",
>        "horizontal-workspace-indicator@tty2.io"
>      ],
> +    "lock-keys": [

Thank you for the reminder.
