From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: 40.1 -> 40.2
Date: Wed, 16 Jun 2021 08:25:07 +0000
Message-ID: <127018.c862160390@nixpkgs.nixlore.dev>
In-Reply-To: <127018@nixpkgs.nixlore.dev>
References: <127018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127018#issuecomment-862160390
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changes](https://ftp.gnome.org/pub/GNOME/sources/evince/40/evince-40.2.news) look okay:

> Evince    40.2
> ==============
>
> build:
>   * Fix t1lib detection (Matt Turner)
>
> shell:
>   * Show password dialog again (Marek Kasik)
>   * Use tmp dir as containing folder for non-native file (Marek Kasik)
>   * Fix build regression when gtk_unix_print is disabled (Chris Mayo)
>   * Explicitly set title in the header bar as a fallback (#1583 <https://gitlab.gnome.org/GNOME/evince/issues/1583>, Germán Poo-Caamaño)
>
> snap:
>   * Update to the gnome 3.38 extension to fix the build (Sebastien Bacher)
>
> Developers:
>   * Chris Mayo, Germán Poo-Caamaño, Marek Kasik, Matt Turner, Sebastien Bacher
>
> Translations:
>   * Jordi Mas (Catalan)
>   * Cheng-Chia Tseng (Chinese (Taiwan))
>   * Yosef Or Boczko (Hebrew)
>   * Andika Triwidada (Indonesian)
>   * Gianvito Cavasoli (Italian)
>   * Pawan Chitrakar (Nepali)
>   * Daniel Mustieles (Spanish)
>
