From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.pygments: add patch for CVE-2021-27291
Date: Sat, 27 Mar 2021 21:46:47 +0000
Message-ID: <117810.c808806986@nixpkgs.nixlore.dev>
In-Reply-To: <117810@nixpkgs.nixlore.dev>
References: <117810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117810#issuecomment-808806986
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Between 2.6.1 and 2.7.4 there are a lot of "updated lexers", it's hard to know what lies behind all of those.

There is a

> Deprecated JsonBareObjectLexer ...

in there
