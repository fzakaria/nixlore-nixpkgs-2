From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-maps: 40.1 -> 40.2
Date: Sat, 05 Jun 2021 10:59:40 +0000
Message-ID: <125780.r676771285@nixpkgs.nixlore.dev>
In-Reply-To: <125780@nixpkgs.nixlore.dev>
References: <125780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125780#pullrequestreview-676771285
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/gnome-maps/40/gnome-maps-40.2.news) look okay:

> 40.2 - Jun 4, 2021
> =========================
> 
> Changes since 40.1
>  - Disable keyboard shortcuts to switch map styles when there's no aerial tiles
>    defined
>  - Fix a crash when starting up with last-used map type being aerial and no
>    aerial tiles are defined
>  - Increase place bubble max width to allow for longer translated strings
>    for the "Directions" button
>  - Fix warning from GtkListStore when adding route points from the context
>    menu
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
