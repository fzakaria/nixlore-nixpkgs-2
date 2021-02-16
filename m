From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: 3.38.1 -> 3.38.2
Date: Tue, 16 Feb 2021 20:48:32 +0000
Message-ID: <113335.r591611492@nixpkgs.nixlore.dev>
In-Reply-To: <113335@nixpkgs.nixlore.dev>
References: <113335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113335#pullrequestreview-591611492
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/evince/3.38/evince-3.38.2.news) look okay:

> Evince    3.38.2
> ================
> 
> libdocument:
>   * Fix parameter type in gtk-doc (Mike Vastola)
>   * Stop trusting phsyical dimensions from monitors ([#1403](https://gitlab.gnome.org/GNOME/evince/issues/1403), [#3115](https://gitlab.gnome.org/GNOME/evince/issues/3115), Mike Vastola)
> 
> libview:
>   * Fix support for HiDPI in link preview ([#1543](https://gitlab.gnome.org/GNOME/evince/issues/1543), Mads Chr. Olesen)
>   * Forgo setting device offset on page surfaces (Andrew Mayorov)
> 
> pdf:
>   * keep same visual appearance between displayed and copied text ([#1085](https://gitlab.gnome.org/GNOME/evince/issues/1085), Nelson Benítez León)
> 
> Developers:
>   * Andrew Mayorov, Mads Chr. Olesen, Mike Vastola, Nelson Benítez León
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
