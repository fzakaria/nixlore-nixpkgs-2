From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Sun, 11 Apr 2021 17:14:17 +0000
Message-ID: <118921.rc611218666@nixpkgs.nixlore.dev>
In-Reply-To: <118921@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r611218666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/net.unvanquished.Unvanquished.desktop b/pkgs/games/unvanquished/net.unvanquished.Unvanquished.desktop
> @@ -0,0 +1,11 @@
> +[Desktop Entry]

Please use makeDesktopItem
