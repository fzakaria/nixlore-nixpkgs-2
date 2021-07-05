From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: 2.50.6 -> 2.50.7
Date: Mon, 05 Jul 2021 10:57:15 +0000
Message-ID: <129293.c874018283@nixpkgs.nixlore.dev>
In-Reply-To: <129293@nixpkgs.nixlore.dev>
References: <129293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129293#issuecomment-874018283
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changes](https://ftp.gnome.org/pub/GNOME/sources/librsvg/2.50/librsvg-2.50.7.news) look okay:

> Version 2.50.7
> ==============
>
> Two cairo-related bug fixes:
>
> - #745 <https://gitlab.gnome.org/GNOME/librsvg/issues/745> - Fix mismatched cairo_save/restore when running in inside the Cairo test suite.
> - #746 <https://gitlab.gnome.org/GNOME/librsvg/issues/746> - Possible cairo_save() without cairo_restore() in render_layer().

/approve
