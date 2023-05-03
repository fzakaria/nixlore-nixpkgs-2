From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gtk: remove gnome-settings-daemon
Date: Wed, 03 May 2023 12:22:21 +0000
Message-ID: <229600.r1410778023@nixpkgs.nixlore.dev>
In-Reply-To: <229600@nixpkgs.nixlore.dev>
References: <229600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229600#pullrequestreview-1410778023
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are still two runtime dependencies:

https://github.com/flatpak/xdg-desktop-portal-gtk/blob/a1558c0096cdaf5d2fbc8ac81c536e818e14b2da/src/settings.c#L273-L277
