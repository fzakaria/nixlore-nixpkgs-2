From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: 2.54.1 -> 2.54.3
Date: Wed, 25 May 2022 07:39:10 +0000
Message-ID: <174436.r984351309@nixpkgs.nixlore.dev>
In-Reply-To: <174436@nixpkgs.nixlore.dev>
References: <174436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174436#pullrequestreview-984351309
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

(https://ftp.gnome.org/pub/GNOME/sources/librsvg/2.54/librsvg-2.54.2.news)

> Version 2.54.2
> ==============
>
> - #823 <https://gitlab.gnome.org/GNOME/librsvg/issues/823> - Fix regressions when computing element geometries.
>
> - Add a --disable-gtk-doc option for the configure script, so people can disable generating documentation for cross-compiling (Matt Turner).
>
> - MSVC: Support generating documentation, and passing introspection paths (Chun-wei Fan)

(https://ftp.gnome.org/pub/GNOME/sources/librsvg/2.54/librsvg-2.54.3.news)

> Version 2.54.3
> ==============
>
> - #866 <https://gitlab.gnome.org/GNOME/librsvg/issues/866> - Fix detection of gi-docgen (David King, Jan Alexander Steffens).
>
> - Install the generated documentation in the correct place so that
>   Devhelp can find it (thanks to Jan Tojnar for pointing this out).

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
