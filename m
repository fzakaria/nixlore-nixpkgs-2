From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-music: 40.0 -> 40.1.1
Date: Wed, 16 Jun 2021 08:32:10 +0000
Message-ID: <127026.r684878657@nixpkgs.nixlore.dev>
In-Reply-To: <127026@nixpkgs.nixlore.dev>
References: <127026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127026#pullrequestreview-684878657
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look okay (https://ftp.gnome.org/pub/GNOME/sources/gnome-music/40/gnome-music-40.1.news and https://ftp.gnome.org/pub/GNOME/sources/gnome-music/40/gnome-music-40.1.1.news):

> Overview of changes in 40.1
> ===========================
>
> • Playlist fixes
> • Fix CPU usage with GStreamer 1.18
> • Flatpak improvements
>
> Bugs fixed:
> - Play bar buggy at end of playlist (#441 <https://gitlab.gnome.org/GNOME/gnome-music/issues/441>)
> - User playlists does not update after adding new songs (#445 <https://gitlab.gnome.org/GNOME/gnome-music/issues/445>)
> - gnome-music fails to start with with future annotations error (#451 <https://gitlab.gnome.org/GNOME/gnome-music/issues/451>)
> - gnome-music uses too much processing power (#443 <https://gitlab.gnome.org/GNOME/gnome-music/issues/443>)
>
> Thanks to our contributor this release:
> - Jean Felder
>
> Updated translation:
> - Vietnamese
> - Hebrew
> - Dutch
>
>
> Overview of changes in 40.1.1
> =============================
>
> • Brown paper bag release fixing an appdata mishap and breaking the build

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
