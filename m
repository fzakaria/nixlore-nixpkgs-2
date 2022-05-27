From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 114: tcpreplay-4.4.1: 2 advisories [7.8]
Date: Fri, 27 May 2022 13:09:11 +0000
Message-ID: <172523.c1139603366@nixpkgs.nixlore.dev>
In-Reply-To: <172523@nixpkgs.nixlore.dev>
References: <172523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172523#issuecomment-1139603366
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to a false positive. Both issues appears to be have been fixed in 4.4.1 https://github.com/appneta/tcpreplay/releases/tag/v4.4.1

Information associated with the CVE IDs appears to be incorrect: versions <= 4.4.0 are vulnerable, 4.4.1 is the first version with the fixes.
