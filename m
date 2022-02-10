From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] palemoon: 29.4.3 -> 29.4.4
Date: Thu, 10 Feb 2022 18:11:39 +0000
Message-ID: <155771.c1035263496@nixpkgs.nixlore.dev>
In-Reply-To: <155771@nixpkgs.nixlore.dev>
References: <155771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155771#issuecomment-1035263496
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://www.palemoon.org/releasenotes.shtml

> v29.4.4 (2022-01-18)
> This is a security update.
> 
> Changes/fixes:
> 
>     Improved application library loading security. DiD
>     Fixed an issue in JavaScript serialization. DiD
>     Fixed a potential out-of-bounds issue in IndexedDB. DiD
>     Fixed a potential issue in widget data handling code. DiD
>     Fixed potentially exploitable crashes in handling truncated/corrupt media files or streams.
>     Fixed an issue in the DOM FileReader code.
>     Updated NSS to 3.52.3 to address a security issue.
>     Fixed the following security issues: CVE-2022-22736, CVE-2022-22741, CVE-2021-4140, CVE-2022-22746, CVE-2022-22744 and CVE-2022-22747.
>     Unified XUL Platform Mozilla Security Patch Summary: 8 fixed, 4 DiD, 17 not applicable.
>
