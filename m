From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 22.06.0 -> 22.08.0
Date: Sat, 06 Aug 2022 00:25:25 +0000
Message-ID: <184461.c1207103321@nixpkgs.nixlore.dev>
In-Reply-To: <184461@nixpkgs.nixlore.dev>
References: <184461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184461#issuecomment-1207103321
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Release 22.07.0:
>
> 
>         core:
>          * Fix crash when filling in forms in some files. Issue #1258
>          * Fix first lines of Annotations sometimes being cut off. Issue #1246
>          * Signatures: Don't crash if the signature doesn't have a common name
>          * CairoFontEngine: increment font_face reference when retrieving from the cache
>          * Add ToUnicode support for lessorequalslant and greaterorequalslant
> 
>         glib:
>          * Add support for stamp annotation
> 
>         build system:
>          * Tweaks on how gperf is run

See https://poppler.freedesktop.org/releases.html

I don't have enough disk space on my laptop to test this package unfortunately.
