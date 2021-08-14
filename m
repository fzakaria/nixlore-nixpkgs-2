From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: 3.40.3 -> 3.40.4
Date: Sat, 14 Aug 2021 09:38:13 +0000
Message-ID: <133899.r730081561@nixpkgs.nixlore.dev>
In-Reply-To: <133899@nixpkgs.nixlore.dev>
References: <133899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133899#pullrequestreview-730081561
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/evolution-data-server/3.40/evolution-data-server-3.40.4.news) look okay:

> Evolution-Data-Server 3.40.4 2021-08-13
> ---------------------------------------
>
> Bug Fixes:
> 	I#346 <https://gitlab.gnome.org/GNOME/evolution-data-server/issues/346> - Camel: "Pipe to program" filter does not work (Milan Crha)
> 	M!74 <https://gitlab.gnome.org/GNOME/evolution-data-server/merge_requests/74> - LDAP: Don't force LDAPS port to 636 (Christoph Ruegge)
>
> Miscellaneous:
> 	CamelMimeFilterToHTML: Speed up read of long lines (Milan Crha)
> 	CamelMimeFilterToHTML: Correct filtering of text without new line at the end (Milan Crha)
> 	alarm-notify: Focus window on status icon click when shown (Milan Crha)
> 	ESoupSession: Let it understand GSSAPI authentication method (Milan Crha)
>
> Translations:
> 	Marek Černocký (cs)
> 	Quentin PAGÈS (oc)
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
