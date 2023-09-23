From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: 3.6.2 -> 3.7.2
Date: Sat, 23 Sep 2023 16:12:15 +0000
Message-ID: <244713.c1732351364@nixpkgs.nixlore.dev>
In-Reply-To: <244713@nixpkgs.nixlore.dev>
References: <244713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244713#issuecomment-1732351364
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This version bump fixes https://nvd.nist.gov/vuln/detail/CVE-2023-30571

It does not. The metadata associated with the CVE entry are not correct.

Upstream issue is still open and AFAIK there is no available fix.
https://github.com/libarchive/libarchive/issues/1876
