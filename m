From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: 2.70.0 -> 2.70.1
Date: Wed, 08 Dec 2021 08:17:52 +0000
Message-ID: <149552.r826124822@nixpkgs.nixlore.dev>
In-Reply-To: <149552@nixpkgs.nixlore.dev>
References: <149552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149552#pullrequestreview-826124822
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/glib-networking/2.70/glib-networking-2.70.1.news) look okay:

> 2.70.1 - December 6, 2021
> =========================
>
>  - Fix crashes when handshake is cancelled (#97 <https://gitlab.gnome.org/GNOME/glib-networking/issues/97>, #176 <https://gitlab.gnome.org/GNOME/glib-networking/issues/176>)
>  - OpenSSL: fix spurious certificate expired verification errors (#179 <https://gitlab.gnome.org/GNOME/glib-networking/issues/179>)
>  - GnuTLS: Fix tests on 32-bit systems (!188 <https://gitlab.gnome.org/GNOME/glib-networking/merge_requests/188>, Simon McVittie)
>  - GnuTLS: Fix crash when invalid priority string is forced (!189 <https://gitlab.gnome.org/GNOME/glib-networking/merge_requests/189>)

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
