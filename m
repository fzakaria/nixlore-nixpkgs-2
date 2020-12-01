From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: flex-2.5.35: 2 advisories [9.8]
Date: Tue, 01 Dec 2020 07:34:41 +0000
Message-ID: <90768.c736282650@nixpkgs.nixlore.dev>
In-Reply-To: <90768@nixpkgs.nixlore.dev>
References: <90768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90768#issuecomment-736282650
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2015-1773 is almost certainly a misvendor.

CVE-2016-6354 is fixed for versions > 2.6.0.  We are currently rocking 2.6.4 so closing.
