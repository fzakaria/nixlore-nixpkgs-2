From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-autoar: 0.4.2 -> 0.4.3
Date: Tue, 15 Feb 2022 10:12:23 +0000
Message-ID: <160130.r882755018@nixpkgs.nixlore.dev>
In-Reply-To: <160130@nixpkgs.nixlore.dev>
References: <160130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160130#pullrequestreview-882755018
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/gnome-autoar/0.4/gnome-autoar-0.4.3.news) look okay:

> Major changes in 0.4.3:
> * Prevent NULL dereference when extracting to root (Ondrej Holy)
> * Do not include basename in error messages (Ondrej Holy)
> * Do not request password when encryption is unsupported (Ignacy Kuchciński)
> * Propagate libarchive errors when extraction failed (Ignacy Kuchciński)
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
