From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: 1.70.0 -> 1.70.1
Date: Fri, 11 Feb 2022 07:59:52 +0000
Message-ID: <158890.c1035958766@nixpkgs.nixlore.dev>
In-Reply-To: <158890@nixpkgs.nixlore.dev>
References: <158890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158890#issuecomment-1035958766
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changes](https://ftp.gnome.org/pub/GNOME/sources/gjs/1.70/gjs-1.70.1.news) look okay:

> Version 1.70.1
> --------------
>
> - Build and crash fixes backported from the development branch.
> - Closed bugs and merge requests:
>   * Handle optional out parameters in callbacks [#439 <https://gitlab.gnome.org/GNOME/gjs/issues/439>, !681 <https://gitlab.gnome.org/GNOME/gjs/merge_requests/681>, Evan Welsh]
>   * Link fails on Debian armel|mipsel|powerpc: needs more -latomic [#442 <https://gitlab.gnome.org/GNOME/gjs/issues/442>, !686 <https://gitlab.gnome.org/GNOME/gjs/merge_requests/686>,Simon McVittie]
>   * gjs/jsapi-util.cpp: fix build on gcc-12 [!697 <https://gitlab.gnome.org/GNOME/gjs/merge_requests/697>, Sergei Trofimovich]
>
