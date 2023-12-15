From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 112: imagemagick-6.9.12-26: 2 advisories [7.5]
Date: Fri, 15 Dec 2023 00:24:05 +0000
Message-ID: <166654.c1857075340@nixpkgs.nixlore.dev>
In-Reply-To: <166654@nixpkgs.nixlore.dev>
References: <166654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166654#issuecomment-1857075340
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For CVE-2021-3610 the fix is available since 6.9.12-14 (https://github.com/ImageMagick/ImageMagick6/commit/b307bcadcdf6ea6819951ac1786b7904f27b25c6), see the following oss-sec thread for reference: https://www.openwall.com/lists/oss-security/2023/06/05/1

CVE-2021-3596 was fixed in 6.9.11-31 (https://github.com/ImageMagick/ImageMagick6/commit/27f314e2e6eb44b661e65008ce1ce46b85a5628b)
