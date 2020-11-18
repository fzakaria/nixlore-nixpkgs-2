From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgda: 5.2.9 -> 5.2.10
Date: Wed, 18 Nov 2020 14:24:29 +0000
Message-ID: <104168.r533495979@nixpkgs.nixlore.dev>
In-Reply-To: <104168@nixpkgs.nixlore.dev>
References: <104168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104168#pullrequestreview-533495979
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look okay: https://ftp.gnome.org/pub/GNOME/sources/libgda/5.2/libgda-5.2.10.news

> ### libgda 5.2.10
>  - MySQL: initial support for JSON type
>  - MySQL: test against 8.0
>  - GdaParser: remove spaces and enters before next statement, fix 203
>  - GdauiSet: fix gdaui_set_source_get_ref_columns() return value, fix [#123](https://gitlab.gnome.org/GNOME/libgda/issues/123)
>  - SqlParser: fix Vala bindings
>  - Vala: added missing variadic methods to VAPI
>  - Removing Python 2 support to use Python 3 by default
>  - Glade catalog and pixmaps installation directory fixed for make distcheck
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
