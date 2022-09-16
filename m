From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] python3Packages.reportlab: Ignore special casing for m1 macs
Date: Fri, 16 Sep 2022 18:58:25 +0000
Message-ID: <191493.c1249704482@nixpkgs.nixlore.dev>
In-Reply-To: <191493@nixpkgs.nixlore.dev>
References: <191493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191493#issuecomment-1249704482
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt interesting that this causes so many more rebuilds on 22.05. Should we scrap this and try the backport-to-staging label instead?
