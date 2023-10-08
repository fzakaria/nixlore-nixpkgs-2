From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetpan: Fix CVE-2022-4121 and more patches
Date: Sun, 08 Oct 2023 09:29:15 +0000
Message-ID: <257609.c1751975597@nixpkgs.nixlore.dev>
In-Reply-To: <257609@nixpkgs.nixlore.dev>
References: <257609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257609#issuecomment-1751975597
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle: Thanks for testing! It seems like the platform restriction is there since the package emerged in de0a388ccf186119b5fc90fca2549a7a8f328dcb back in 2014. Thus, I have removed it and force pushed an updated version.
