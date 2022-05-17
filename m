From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsForQt5.mauiPackages: init at 2.1.2
Date: Tue, 17 May 2022 02:09:28 +0000
Message-ID: <173337.rc874294658@nixpkgs.nixlore.dev>
In-Reply-To: <173337.patch.a2a17d3349cc@nixpkgs.nixlore.dev>
References: <173337@nixpkgs.nixlore.dev> <173337.patch.a2a17d3349cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173337#discussion_r874294658
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/maui/fetch.sh b/pkgs/applications/maui/fetch.sh
> @@ -0,0 +1 @@
> +WGET_ARGS=( https://download.kde.org/stable/maui/ -A '*-2.1.2.tar.xz' )

Someone with a Telegram account could ask upstream whether they'd consider publishing under `https://download.kde.org/stable/maui/2.1.2` like KDE Gear and Plasma Mobile Gear.
