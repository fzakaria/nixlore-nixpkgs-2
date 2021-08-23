From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.mutter: 40.1 -> 40.4
Date: Mon, 23 Aug 2021 11:48:56 +0000
Message-ID: <135393.r736025952@nixpkgs.nixlore.dev>
In-Reply-To: <135393@nixpkgs.nixlore.dev>
References: <135393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135393#pullrequestreview-736025952
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changes](https://ftp.gnome.org/pub/GNOME/sources/mutter/40/mutter-40.2.news) look okay:

> 40.2
> ====
> * Fix mouse position in remote desktop with fractional scaling [Pascal; !1867 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1867>]
> * Fix fd leak [Carlos; !1875 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1875>]
> * Disable KMS modifiers on radeon driver [Carlos; !1872 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1872>]
> * Fix adding virtual monitor to physical session [Jonas; !1891 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1891>]
> * Unbreak press-drag-release to pop up and select right click menus
>   [Carlos; !1885 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1885>]
> * Fix VKMS detection [Jonas; !1892 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1892>]
> * Misc. bug fixes [Jonas, Daniel, Florian; !1876 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1876>, !1873 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1873>, !1890 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1890>, !1884 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1884>]
>
> Contributors:
>   Jonas Ådahl, Carlos Garnacho, Florian Müllner, Pascal Nowack, Daniel van Vugt
>
> Translators:
>   Pawan Chitrakar [ne], Charles Monzat [fr]
>

[Changes](https://ftp.gnome.org/pub/GNOME/sources/mutter/40/mutter-40.2.1.news) look okay:

> 40.2.1
> ======
> * Fixed crash [Jonas; !1895 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1895>]
>
> Contributors:
>   Jonas Ådahl
>

[Changes](https://ftp.gnome.org/pub/GNOME/sources/mutter/40/mutter-40.3.news) look okay:

> 40.3
> ====
> * Fix area screencasts when window is unredirected [Michel; #1707 <https://gitlab.gnome.org/GNOME/mutter/issues/1707>]
> * Fix mapping tablet to monitor [Christoph; #1712 <https://gitlab.gnome.org/GNOME/mutter/issues/1712>]
> * Fixed crash [Jonas; !1910 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1910>]
> * Misc. bug fixes [Jonas, Carlos; !1911 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1911>, !1920 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1920>]
>
> Contributors:
>   Jonas Ådahl, Michel Dänzer, Carlos Garnacho, Christoph Trassl
>
> Translators:
>   Dušan Kazik [sk], Chao-Hsiung Liao [zh_TW]
>

[Changes](https://ftp.gnome.org/pub/GNOME/sources/mutter/40/mutter-40.4.news) look okay:

> 40.4
> ====
> * Don't require a newly attached buffer to apply state [Christian, Jonas; !1795 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1795>]
> * Fix upside-down Xshape surface with EGLstream [Robert; !1937 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1937>]
> * Misc. bug fixes and cleanups [Jonas; !1942 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1942>, !1912 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1912>]
>
> Contributors:
>   Robert Mader, Christian Rauch, Jonas Ådahl
>
> Translators:
>   Marek Černocký [cs]
