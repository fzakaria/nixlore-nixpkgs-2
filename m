From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: 3.42.2 -> 3.42.3
Date: Sun, 09 Jan 2022 21:23:24 +0000
Message-ID: <154185.r847306116@nixpkgs.nixlore.dev>
In-Reply-To: <154185@nixpkgs.nixlore.dev>
References: <154185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154185#pullrequestreview-847306116
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/evolution-data-server/3.42/evolution-data-server-3.42.3.news) look okay:

> Evolution-Data-Server 3.42.3 2022-01-07
> ---------------------------------------
>
> Bug Fixes:
> 	I#368 <https://gitlab.gnome.org/GNOME/evolution-data-server/issues/368> - Calendar: X-EVOLUTION-ENDDATE can be calculated incorrectly
> 	I#371 <https://gitlab.gnome.org/GNOME/evolution-data-server/issues/371> - e-cal-util: Fix timezone clamp with DUE date only
>
> Miscellaneous:
> 	e-cal-client: Correct non-NULL check in e_cal_client_create_objects_sync()
> 	Calendar: Adapt to libical 3.0.12 change
>
> Translations:
> 	Gianvito Cavasoli (it)
> 	Quentin PAGÈS (oc)

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
