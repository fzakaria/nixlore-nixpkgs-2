From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 98: mediawiki-1.35.0: 11 advisories [8.8]
Date: Tue, 19 Jan 2021 18:07:41 +0000
Message-ID: <109192.c763022808@nixpkgs.nixlore.dev>
In-Reply-To: <109192@nixpkgs.nixlore.dev>
References: <109192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109192#issuecomment-763022808
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following CVEs should be fixed by #109584:
 * CVE-2020-35474
 * CVE-2020-35478
 * CVE-2020-35479
 * CVE-2020-35477
 * CVE-2020-35480

The vulnerable code paths for the remaining CVEs (CVE-2020-35625, CVE-2020-35626, CVE-2020-35623, CVE-2020-35622, CVE-2020-35624) are not present in the nixpkgs Mediawiki package.
