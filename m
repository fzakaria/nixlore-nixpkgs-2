From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: 3.40.2 -> 3.40.3
Date: Fri, 09 Jul 2021 22:37:42 +0000
Message-ID: <129784.r703429375@nixpkgs.nixlore.dev>
In-Reply-To: <129784@nixpkgs.nixlore.dev>
References: <129784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129784#pullrequestreview-703429375
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/evolution-data-server/3.40/evolution-data-server-3.40.3.news) look okay:

> Evolution-Data-Server 3.40.3 2021-07-09
> ---------------------------------------
>
> Bug Fixes:
>
> - I#336 <https://gitlab.gnome.org/GNOME/evolution-data-server/issues/336> - Handle "Object is out of sync" during backend refresh better (Milan Crha)
>
> Miscellaneous:
>
> - tests: Workaround libphonenumber behavior change (Milan Crha)
> - test-book-client-write-write: Fix occasional test failure (Milan Crha)
> - IMAPx: Change how Junk and NotJunk flags are handled (Milan Crha)
> - ECalBackendFile: Free interval tree only when being allocated (Milan Crha)

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
