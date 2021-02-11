From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gthumb: 3.10.1 -> 3.10.2
Date: Thu, 11 Feb 2021 09:51:00 +0000
Message-ID: <111919.r588384955@nixpkgs.nixlore.dev>
In-Reply-To: <111919@nixpkgs.nixlore.dev>
References: <111919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111919#pullrequestreview-588384955
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/gthumb/3.10/gthumb-3.10.2.news) look okay:

> version 3.10.2
> --------------
> 
>  Bugs fixed:
> 
>   * Continuously reloads image when it is only image in folder ([!153](https://gitlab.gnome.org/GNOME/gthumb/merge_requests/153))
>   * exiv2: remove the charset= prefix from strings ([!137](https://gitlab.gnome.org/GNOME/gthumb/merge_requests/137))
>   * Fixed jump to bottom when selecting thumbnails with mouse ([!147](https://gitlab.gnome.org/GNOME/gthumb/merge_requests/147))
>   * gThumb opens import tool if the import tool is already opened ([!133](https://gitlab.gnome.org/GNOME/gthumb/merge_requests/133))
>   * Image viewer: fixed bright line visual artifacts ([!118](https://gitlab.gnome.org/GNOME/gthumb/merge_requests/118))
>   * Search: 
>     - fixed possible crash after cancelling a search;
>     - do not count duplicated files;
>     - stop the previous search before starting the new one;
>     - stop searching if the user changes location.
> 
>  New or updated application translations:
> 
>   * German - Germany (Christian Kirbach)
>   * Hungarian (Balázs Úr)
>   * Romanian (Adi Roiban)
>   * čeština (Marek Černocký)
>   * српски (Мирослав Николић)
> 
>  New or updated manual translations:
> 
>   * Indonesian (Andika Triwidada)
>   * čeština (Marek Černocký)
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
